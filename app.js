(() => {
  "use strict";

  const state = {
    staticMode: false,
    staticBasePath: "",
    presets: [],
    jobId: null,
    job: null,
    pollTimer: null,
    activeView: "partition",
    activePolicyPrefix: "", // "" for single compile, or "static/" / "hybrid/" etc. from Compare tab
    activeMlir: "frontend.mlir",
    showRawDot: false,
    zoom: 1,
    panX: 0,
    panY: 0,
    dragging: false,
    dragStartX: 0,
    dragStartY: 0,
  };

  const $ = (id) => document.getElementById(id);

  function setBadge(status) {
    const el = $("jobBadge");
    const s = (status || "IDLE").toUpperCase();
    el.textContent = s;
    el.className = "badge " + (
      s === "PASS" ? "badge-pass" :
      s === "FAIL" ? "badge-fail" :
      (s === "RUNNING" || s === "QUEUED") ? "badge-running" : "badge-idle"
    );
  }

  function updateLineCount() {
    const lines = $("codeEditor").value.split("\n").length;
    $("lineCount").textContent = `${lines} lines`;
  }

  function applyTransform() {
    $("svgStage").style.transform = `translate(${state.panX}px, ${state.panY}px) scale(${state.zoom})`;
    $("zoomLabel").textContent = `${Math.round(state.zoom * 100)}%`;
  }

  function fitSvgToViewport() {
    const vp = $("svgViewport");
    const svg = $("svgStage").querySelector("svg");
    if (!svg) {
      state.zoom = 1; state.panX = 0; state.panY = 0;
      applyTransform();
      return;
    }
    const vb = svg.viewBox && svg.viewBox.baseVal;
    if (vb && vb.width > 0 && vb.height > 0) {
      svg.setAttribute("width", String(vb.width));
      svg.setAttribute("height", String(vb.height));
    }
    const svgW = (vb && vb.width) || svg.getBoundingClientRect().width || 800;
    const svgH = (vb && vb.height) || svg.getBoundingClientRect().height || 600;
    const pad = 40;
    const scaleX = (vp.clientWidth - pad) / Math.max(svgW, 1);
    const scaleY = (vp.clientHeight - pad) / Math.max(svgH, 1);
    state.zoom = Math.max(0.15, Math.min(1.25, Math.min(scaleX, scaleY)));
    state.panX = Math.max(8, (vp.clientWidth - svgW * state.zoom) / 2);
    state.panY = 8;
    applyTransform();
  }

  async function loadHealth() {
    try {
      const res = await fetch("/api/health");
      const data = await res.json();
      const wrap = $("toolHealth");
      wrap.innerHTML = "";
      const labels = {
        hls_clang: "hls-clang",
        hls_scalar_opt: "hls-scalar-opt",
        dot: "dot",
        iverilog: "iverilog",
        verilator: "verilator",
        yosys: "yosys",
        nextpnr_ice40: "nextpnr",
      };
      for (const [key, label] of Object.entries(labels)) {
        const ok = Boolean(data.tools && data.tools[key]);
        const span = document.createElement("span");
        span.className = `tool-pill ${ok ? "ok" : "miss"}`;
        span.textContent = label;
        span.title = ok ? data.tools[key] : `${label} not found`;
        wrap.appendChild(span);
      }
      if (!res.ok) throw new Error(`HTTP ${res.status}`);
    } catch (_) {
      await enableStaticShowcaseMode();
    }
  }

  async function enableStaticShowcaseMode() {
    state.staticMode = true;
    const wrap = $("toolHealth");
    wrap.innerHTML = '<span class="tool-pill ok">GitHub Pages Static Showcase</span><span class="tool-pill ok">Pre-Compiled LLVM/CIRCT Artifacts</span>';
    $("consoleLog").textContent = "Running in GitHub Pages Static Showcase mode. Select any benchmark and policy, then click Compile & Visualize (or Compare All 4 Policies) to inspect pre-compiled LLVM/CIRCT graphs & SystemVerilog.";
    try {
      const res = await fetch("./data/manifest.json", { cache: "no-store" });
      const data = await res.json();
      state.presets = data.presets || [];
      const sel = $("presetSelect");
      sel.innerHTML = "";
      state.presets.forEach((p, idx) => {
        const opt = document.createElement("option");
        opt.value = String(idx);
        opt.textContent = p.name;
        sel.appendChild(opt);
      });
      if (state.presets.length) {
        sel.value = "0";
        applyPreset(0);
        await loadStaticRun(state.presets[0], "auto", false);
      }
    } catch (err) {
      $("consoleLog").textContent = `Static manifest not found: ${err}`;
    }
  }

  async function loadStaticRun(preset, reqPol, isCompare) {
    if (!preset || !preset.runs) return;
    const avail = Object.keys(preset.runs);
    const chosen = preset.runs[reqPol] ? reqPol : (preset.runs.auto ? "auto" : avail[0]);
    const run = preset.runs[chosen];
    if (!run) return;

    state.jobId = "static";
    state.staticBasePath = `${preset.top}/`;
    state.activePolicyPrefix = `${chosen}/`;
    const compareRows = avail.map((pol) => ({
      policy: pol,
      arch_report: preset.runs[pol].arch_report,
      latency_profile: preset.runs[pol].latency_profile,
      artifacts: (preset.runs[pol].artifacts || []).map((f) => `${pol}/${f}`),
      yosys: null,
      hx8k: null,
    }));
    state.job = {
      id: "static",
      kind: isCompare ? "compare" : "compile",
      status: "PASS",
      top: preset.top,
      sched: chosen,
      arch_report: run.arch_report,
      latency_profile: run.latency_profile,
      artifacts: [],
      compare_rows: compareRows,
    };
    setBadge("PASS");
    $("consoleLog").textContent = `[Static Showcase] Loaded pre-compiled '${preset.top}' (${chosen.toUpperCase()}). Available policies: ${avail.join(", ")}.`;
    updateKpis(state.job);
    renderCompareTable(state.job);
    renderArtifactsList(state.job);
    if (isCompare) activateTab("compare");
    await Promise.all([loadActiveGraph(), loadSystemVerilog(), loadMlir()]);
  }

  async function loadPresets() {
    if (state.staticMode) return;
    try {
      const res = await fetch("/api/presets");
      const data = await res.json();
      state.presets = data.presets || [];
      const sel = $("presetSelect");
      sel.innerHTML = "";
      if (!state.presets.length) {
        const opt = document.createElement("option");
        opt.value = "";
        opt.textContent = "(No presets found)";
        sel.appendChild(opt);
        return;
      }
      state.presets.forEach((p, idx) => {
        const opt = document.createElement("option");
        opt.value = String(idx);
        opt.textContent = p.name;
        sel.appendChild(opt);
      });
      const defaultIdx = Math.max(0, state.presets.findIndex((p) => p.name === "omp_irregular"));
      sel.value = String(defaultIdx);
      applyPreset(defaultIdx);
    } catch (err) {
      $("consoleLog").textContent = `Failed to load presets: ${err}`;
    }
  }

  function applyPreset(idx) {
    const p = state.presets[idx];
    if (!p) return;
    $("topInput").value = p.top;
    $("codeEditor").value = p.code;
    $("vectorsEditor").value = p.vectors ? JSON.stringify(p.vectors) : "";
    updateLineCount();
  }

  function buildPayload() {
    let vectors = null;
    const rawVec = $("vectorsEditor").value.trim();
    if (rawVec) {
      vectors = JSON.parse(rawVec);
    }
    return {
      code: $("codeEditor").value,
      top: $("topInput").value.trim(),
      sched: $("schedSelect").value,
      rounds: Number($("roundsSelect").value),
      steal_limit: Number($("stealInput").value || 0),
      mem_ports: Number($("memPortsSelect").value),
      mem_net: $("memNetSelect").value,
      bfly_perm: $("bflyPermInput").value.trim(),
      compact: $("compactChk").checked,
      bram: $("bramChk").checked,
      verify: $("verifyChk").checked,
      vectors,
      run_yosys: $("yosysChk").checked,
      run_hx8k: $("hx8kChk").checked,
    };
  }

  async function submitJob(endpoint) {
    if (state.staticMode) {
      const idx = Number($("presetSelect").value || 0);
      const preset = state.presets[idx];
      const memNet = $("memNetSelect") ? $("memNetSelect").value : "auto";
      const bflyPerm = $("bflyPermInput") ? $("bflyPermInput").value.trim() : "";
      let reqPol = $("schedSelect").value;
      if (memNet === "butterfly") {
        reqPol = bflyPerm ? "butterfly_perm" : "butterfly";
      }
      await loadStaticRun(preset, reqPol, endpoint === "/api/compare");
      return;
    }
    let payload;
    try {
      payload = buildPayload();
    } catch (err) {
      $("consoleLog").textContent = `Invalid input: ${err.message}`;
      setBadge("FAIL");
      return;
    }

    if (state.pollTimer) clearInterval(state.pollTimer);
    $("compileBtn").disabled = true;
    $("compareBtn").disabled = true;
    setBadge("QUEUED");
    $("consoleLog").textContent = `Submitting ${endpoint} for top='${payload.top}' (${payload.sched})...\n`;
    state.activePolicyPrefix = "";
    $("graphContextBar").classList.add("hidden");
    $("svgStage").innerHTML = `<div class="empty-state">Compiling <code>${payload.top}</code> (${payload.sched})...</div>`;
    $("rawDotView").textContent = "Compiling...";
    $("svCodeView").textContent = "Compiling...";
    $("mlirCodeView").textContent = "Compiling...";

    try {
      const res = await fetch(endpoint, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });
      const data = await res.json();
      if (!res.ok) {
        throw new Error(data.error || `HTTP ${res.status}`);
      }
      state.jobId = data.job_id;
      if (endpoint === "/api/compare") {
        activateTab("compare");
      }
      pollJob();
      state.pollTimer = setInterval(pollJob, 700);
    } catch (err) {
      $("consoleLog").textContent += `\nError: ${err.message}\n`;
      setBadge("FAIL");
      $("compileBtn").disabled = false;
      $("compareBtn").disabled = false;
    }
  }

  async function pollJob() {
    if (!state.jobId) return;
    try {
      const res = await fetch(`/api/jobs/${state.jobId}`);
      const job = await res.json();
      state.job = job;
      setBadge(job.status);

      const logEl = $("consoleLog");
      const atBottom = logEl.scrollTop + logEl.clientHeight >= logEl.scrollHeight - 24;
      logEl.textContent = job.log || (job.error ? `Error: ${job.error}` : "Running...");
      if (job.error && !logEl.textContent.includes(job.error)) {
        logEl.textContent += `\n[ERROR] ${job.error}\n`;
      }
      if (atBottom) logEl.scrollTop = logEl.scrollHeight;

      updateKpis(job);
      renderCompareTable(job);
      renderArtifactsList(job);

      if (job.status === "PASS" || job.status === "FAIL") {
        clearInterval(state.pollTimer);
        state.pollTimer = null;
        $("compileBtn").disabled = false;
        $("compareBtn").disabled = false;

        const zipBtn = $("downloadZipBtn");
        zipBtn.href = `/api/download/${job.id}.zip`;
        zipBtn.classList.remove("disabled");

        if (job.status === "PASS") {
          if (job.kind === "compare" && job.compare_rows && job.compare_rows.length) {
            state.activePolicyPrefix = `${job.compare_rows[0].policy}/`;
          }
          await Promise.all([loadActiveGraph(), loadSystemVerilog(), loadMlir()]);
        }
      }
    } catch (err) {
      $("consoleLog").textContent += `\nPoll error: ${err.message}\n`;
    }
  }

  function updateKpis(job) {
    const ar = job.arch_report;
    const forks = (ar && ar.forks) ? ar.forks : [];
    const scheds = forks.length ? [...new Set(forks.map((f) => f.scheduler.toUpperCase()))].join(", ") : (job.sched || "—").toUpperCase();
    $("kpiPolicy").textContent = scheds;

    if (forks.length) {
      const wList = forks.map((f) => `${f.workers}W`).join(" + ");
      $("kpiRegions").textContent = `${forks.length} region(s) (${wList})`;
    } else {
      $("kpiRegions").textContent = ar ? "Sequential (0 forks)" : "—";
    }

    const lp = (job.latency_profile && job.latency_profile[0]) || null;
    if (lp) {
      const cv = lp.cv_milli != null ? `CV ${(lp.cv_milli / 1000).toFixed(2)}` : "";
      const cls = lp.classes ? `[${lp.classes.join(",")}]` : "";
      $("kpiWp2").textContent = `${cls} ${cv}`.trim() || "—";
      $("kpiWp2").title = JSON.stringify(lp);
    } else {
      $("kpiWp2").textContent = "—";
    }

    if (job.hx8k && job.hx8k.lcs != null) {
      $("kpiFpga").textContent = `${job.hx8k.lcs} LCs @ ${job.hx8k.fmax_mhz ?? "?"} MHz`;
    } else if (job.yosys) {
      $("kpiFpga").textContent = `${job.yosys.lut4} LUT4 / ${job.yosys.ff} FF / ${job.yosys.bram} BRAM`;
    } else {
      $("kpiFpga").textContent = "Not requested";
    }
  }

  function artifactUrl(relPath) {
    if (state.staticMode) {
      return `./data/runs/${state.staticBasePath}${relPath}`;
    }
    return `/api/artifact/${state.jobId}/${relPath}`;
  }

  async function loadActiveGraph() {
    if (!state.jobId || !state.job) return;
    const top = state.job.top;
    const prefix = state.activePolicyPrefix;
    const base = `${prefix}${top}_${state.activeView}`;
    const svgPath = `${base}.svg`;
    const dotPath = `${base}.dot`;

    const ctxBar = $("graphContextBar");
    if (prefix) {
      ctxBar.textContent = `Inspecting Compare policy: ${prefix.replace("/", "").toUpperCase()} — ${top}_${state.activeView}`;
      ctxBar.classList.remove("hidden");
    } else {
      ctxBar.classList.add("hidden");
    }

    $("downloadSvgLink").href = artifactUrl(svgPath);
    $("downloadDotLink").href = artifactUrl(dotPath);

    let dotText = "";
    try {
      const dotRes = await fetch(artifactUrl(dotPath), { cache: "no-store" });
      if (dotRes.ok) {
        dotText = await dotRes.text();
        $("downloadDotLink").classList.remove("disabled");
      } else {
        $("downloadDotLink").classList.add("disabled");
      }
    } catch (_) {
      $("downloadDotLink").classList.add("disabled");
    }
    $("rawDotView").textContent = dotText || `Artifact ${dotPath} not generated for this run.`;

    try {
      const svgRes = await fetch(artifactUrl(svgPath), { cache: "no-store" });
      if (svgRes.ok) {
        const svgText = await svgRes.text();
        $("svgStage").innerHTML = svgText;
        $("downloadSvgLink").classList.remove("disabled");
        wireSvgNodeInteractions();
        requestAnimationFrame(fitSvgToViewport);
      } else {
        $("downloadSvgLink").classList.add("disabled");
        $("svgStage").innerHTML = `<div class="empty-state">No <code>${svgPath}</code> found. Toggle <strong>Raw .dot</strong> or choose another view.</div>`;
      }
    } catch (err) {
      $("svgStage").innerHTML = `<div class="empty-state">Error loading SVG: ${err.message}</div>`;
    }
  }


  function jumpToSvToken(token) {
    activateTab("verilog");
    const pre = $("svCodeView");
    const text = pre.textContent || "";
    const lines = text.split("\n");
    const idx = lines.findIndex((ln) => ln.includes(token));
    if (idx >= 0) {
      const approxLineH = 18;
      pre.scrollTop = Math.max(0, (idx - 3) * approxLineH);
      $("svFilename").textContent = `${state.activePolicyPrefix}${state.job.top}.sv (matched '${token}' at line ${idx + 1})`;
    }
  }

  function wireSvgNodeInteractions() {
    const svg = $("svgStage").querySelector("svg");
    if (!svg) return;
    const ctxBar = $("graphContextBar");
    svg.querySelectorAll("g.node").forEach((g) => {
      const nid = g.getAttribute("id") || "";
      const titleEl = g.querySelector("title");
      const aEl = g.querySelector("a");
      const tip = (aEl && (aEl.getAttribute("xlink:title") || aEl.getAttribute("title")))
        || (titleEl && titleEl.textContent) || nid;
      if (!nid && !tip) return;
      g.style.cursor = "pointer";
      g.addEventListener("click", (e) => {
        e.stopPropagation();
        svg.querySelectorAll("g.node.selected-node").forEach((n) => n.classList.remove("selected-node"));
        g.classList.add("selected-node");
        const cleanTok = nid.replace(/^node_/, "").replace(/^reg_/, "").replace(/^code_/, "");
        ctxBar.innerHTML = "";
        const span = document.createElement("span");
        span.textContent = `Selected: ${tip}`;
        ctxBar.appendChild(span);
        if (cleanTok && state.job) {
          const btn = document.createElement("button");
          btn.className = "btn btn-secondary btn-sm";
          btn.style.marginLeft = "10px";
          btn.textContent = `Find '${cleanTok}' in .sv`;
          btn.addEventListener("click", () => jumpToSvToken(cleanTok));
          ctxBar.appendChild(btn);
        }
        ctxBar.classList.remove("hidden");
      });
    });
  }

  async function loadSystemVerilog() {
    if (!state.jobId || !state.job) return;
    const rel = `${state.activePolicyPrefix}${state.job.top}.sv`;
    $("svFilename").textContent = rel;
    try {
      const res = await fetch(artifactUrl(rel), { cache: "no-store" });
      if (!res.ok) {
        $("svCodeView").textContent = `Could not load ${rel}.`;
        $("downloadSvLink").classList.add("disabled");
        return;
      }
      $("svCodeView").textContent = await res.text();
      $("downloadSvLink").href = artifactUrl(rel);
      $("downloadSvLink").classList.remove("disabled");
    } catch (err) {
      $("svCodeView").textContent = `Error loading SystemVerilog: ${err.message}`;
    }
  }

  async function loadMlir() {
    if (!state.jobId || !state.job) return;
    const rel = `${state.activePolicyPrefix}${state.activeMlir}`;
    try {
      const res = await fetch(artifactUrl(rel), { cache: "no-store" });
      $("mlirCodeView").textContent = res.ok ? await res.text() : `${rel} not found for this job.`;
    } catch (err) {
      $("mlirCodeView").textContent = `Error loading MLIR: ${err.message}`;
    }
  }

  function renderCompareTable(job) {
    const tbody = $("compareTbody");
    const rows = job.compare_rows || [];
    if (!rows.length) return;
    tbody.innerHTML = "";
    for (const row of rows) {
      const tr = document.createElement("tr");
      const forks = (row.arch_report && row.arch_report.forks) || [];
      const regDesc = forks.length
        ? forks.map((f) => `${f.workers}W ${f.scheduler}`).join(", ")
        : "seq";
      const yosysDesc = row.yosys
        ? `${row.yosys.lut4} / ${row.yosys.ff} / ${row.yosys.bram}`
        : "—";
      const hx8kDesc = row.hx8k
        ? `${row.hx8k.lcs ?? "?"} LCs / ${row.hx8k.fmax_mhz ?? "?"} MHz (${row.hx8k.status})`
        : "—";

      tr.innerHTML = `
        <td><strong>${row.policy.toUpperCase()}</strong></td>
        <td>${regDesc}</td>
        <td>${yosysDesc}</td>
        <td>${hx8kDesc}</td>
        <td>
          <button class="btn btn-secondary btn-sm" data-inspect-pol="${row.policy}" data-inspect-view="partition">Partition SVG</button>
          <button class="btn btn-ghost btn-sm" data-inspect-pol="${row.policy}" data-inspect-view="arch">Arch SVG</button>
          <button class="btn btn-ghost btn-sm" data-inspect-sv="${row.policy}">.sv</button>
        </td>
      `;
      tbody.appendChild(tr);
    }

    tbody.querySelectorAll("[data-inspect-pol]").forEach((btn) => {
      btn.addEventListener("click", async () => {
        state.activePolicyPrefix = `${btn.dataset.inspectPol}/`;
        state.activeView = btn.dataset.inspectView;
        syncDotPills();
        activateTab("graph");
        await Promise.all([loadActiveGraph(), loadSystemVerilog(), loadMlir()]);
      });
    });
    tbody.querySelectorAll("[data-inspect-sv]").forEach((btn) => {
      btn.addEventListener("click", async () => {
        state.activePolicyPrefix = `${btn.dataset.inspectSv}/`;
        activateTab("verilog");
        await loadSystemVerilog();
      });
    });
  }

  function renderArtifactsList(job) {
    const list = $("artifactList");
    const items = [];
    (job.artifacts || []).forEach((f) => items.push(f));
    (job.compare_rows || []).forEach((r) => (r.artifacts || []).forEach((f) => items.push(f)));
    if (!items.length) return;
    list.innerHTML = "";
    for (const rel of items) {
      const li = document.createElement("li");
      li.className = "artifact-item";
      li.innerHTML = `
        <span>${rel}</span>
        <a class="btn btn-ghost btn-sm" href="${artifactUrl(rel)}" target="_blank" rel="noopener">Open</a>
      `;
      list.appendChild(li);
    }
  }

  function activateTab(tabName) {
    document.querySelectorAll(".tab").forEach((b) => b.classList.toggle("active", b.dataset.tab === tabName));
    document.querySelectorAll(".tab-panel").forEach((p) => p.classList.toggle("active", p.id === `tab-${tabName}`));
  }

  function syncDotPills() {
    document.querySelectorAll("#dotViewButtons .pill").forEach((b) => {
      b.classList.toggle("active", b.dataset.view === state.activeView);
    });
  }

  function wireEvents() {
    $("presetSelect").addEventListener("change", (e) => applyPreset(Number(e.target.value)));
    $("codeEditor").addEventListener("input", updateLineCount);
    $("codeEditor").addEventListener("keydown", (e) => {
      if (e.key === "Tab") {
        e.preventDefault();
        const el = e.target;
        const start = el.selectionStart;
        const end = el.selectionEnd;
        el.value = el.value.slice(0, start) + "  " + el.value.slice(end);
        el.selectionStart = el.selectionEnd = start + 2;
      }
    });

    $("compileBtn").addEventListener("click", () => submitJob("/api/compile"));
    $("compareBtn").addEventListener("click", () => submitJob("/api/compare"));
    $("clearLogBtn").addEventListener("click", () => { $("consoleLog").textContent = ""; });

    document.querySelectorAll(".tab").forEach((btn) => {
      btn.addEventListener("click", () => activateTab(btn.dataset.tab));
    });

    document.querySelectorAll("#dotViewButtons .pill").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.activeView = btn.dataset.view;
        syncDotPills();
        loadActiveGraph();
      });
    });

    document.querySelectorAll("[data-mlir]").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.activeMlir = btn.dataset.mlir;
        document.querySelectorAll("[data-mlir]").forEach((b) => b.classList.toggle("active", b === btn));
        loadMlir();
      });
    });

    $("toggleDotBtn").addEventListener("click", () => {
      state.showRawDot = !state.showRawDot;
      $("rawDotView").classList.toggle("hidden", !state.showRawDot);
      $("svgViewport").classList.toggle("hidden", state.showRawDot);
      $("toggleDotBtn").textContent = state.showRawDot ? "Visual .svg" : "Raw .dot";
    });

    $("zoomInBtn").addEventListener("click", () => { state.zoom = Math.min(4, state.zoom * 1.2); applyTransform(); });
    $("zoomOutBtn").addEventListener("click", () => { state.zoom = Math.max(0.15, state.zoom / 1.2); applyTransform(); });
    $("zoomFitBtn").addEventListener("click", fitSvgToViewport);

    const vp = $("svgViewport");
    vp.addEventListener("wheel", (e) => {
      e.preventDefault();
      const factor = e.deltaY < 0 ? 1.12 : 0.89;
      state.zoom = Math.max(0.15, Math.min(4, state.zoom * factor));
      applyTransform();
    }, { passive: false });
    vp.addEventListener("mousedown", (e) => {
      state.dragging = true;
      state.dragStartX = e.clientX - state.panX;
      state.dragStartY = e.clientY - state.panY;
    });
    window.addEventListener("mousemove", (e) => {
      if (!state.dragging) return;
      state.panX = e.clientX - state.dragStartX;
      state.panY = e.clientY - state.dragStartY;
      applyTransform();
    });
    window.addEventListener("mouseup", () => { state.dragging = false; });

    $("copySvBtn").addEventListener("click", () => navigator.clipboard?.writeText($("svCodeView").textContent));
    $("copyMlirBtn").addEventListener("click", () => navigator.clipboard?.writeText($("mlirCodeView").textContent));
  }

  wireEvents();
  loadHealth().then(() => { if (!state.staticMode) loadPresets(); });
})();
