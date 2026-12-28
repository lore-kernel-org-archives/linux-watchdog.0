Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457024;
	b=usnXMWiA8FI4kQc+E7LuDUV1Q5YpXxlkL0DauuqcrWPv1qCLMu/aDuvyzmyxVgCHf/lb
	 w+AY+mB4rxNlgRSm+eBJtIyz0xRbJllstN/6DJ63B3YFFW9zr/B2GGgdh+rmXCu3qHds7
	 Tj9oL73+KEK5dL+w0FDokMasNa+DdRo01BpZrX6HX8p1D9Rlxftjh8xoRZN9/CBNxxBpy
	 tmLV35EPeNhE69wJbUS71kSRwcdECe7MC9S/hcAUqkIfy8orepZJns1NsPHL+HRCgGsOG
	 knMfy9j6u+fLXxxJPRnSk8YbwYmOFWZNJT/hkYLzDmkFH8s6XqQjQy6NFT2GE860ChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457024;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ejNJdqYncCdBoVS9jUxaca0hmAccqAg8L2w2YsX0HP8=;
	b=LwOKL1IO+7/JNWylg6bCIBzupYa6lF3qXh4ArHniUvYxd0ZnOQ1QKTdCqAlOrk6hlzx0
	 Lzy4WBrZMvbAS3eAtihyw9TLPR8mda6f52xCQdmupRPsEs17QmMVDAYo/0fq9guuuLr5J
	 oiIM/l2UWm+DPKpJgqF6aWZFjhLKNXfjAJcrDCU8QViq3Rdo5D3M1F3yJ9/W11Xn5aUNB
	 E4hrfb1Gc6pTuWx1LwQTdI2zkKLF+faT66p9doUX0xys07SR7L4U3y8H9QKfdCeUgUVUM
	 aGQbN68SnHMqYvi9VzOiEIZUt4XWHml4B7Try6nNxwrEbS/aHnJsU0o+t2mvAPOt66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BC8606A68A
	for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 11:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BC8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce41378f809so4017301a12.1
        for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 03:23:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457023; x=1799061823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejNJdqYncCdBoVS9jUxaca0hmAccqAg8L2w2YsX0HP8=;
        b=IhT7/u3p+wUxNYy7v6Mtoxsj/GvGj2qVLxBQRdIl1NdOonLUjTfs5Qc0XpsHl/aPaL
         VTVDajYtcvo6bQHEu0iXms2TyOs712AeErB0NhrXk1zaV9KFcKcYw0KO2CR1wmTcumb4
         otRcXZA+P6k8UqEyHq+UIIGCtCSXi6MEfwK4uADlViAcvAI89AAz7v1cOlgRtaCYwK+5
         ynXmdU6DoAhvfJzOl05XbAJZXtvYNxkcIZZCEwEhqd4o0SplDeWRR/h7Z4SzQxO1SoJK
         3d4X3TvrRk1YEiPRvvzKySRwC6a4lj1HHSnxJJhybOl07poQl0fiLwieeCgAZPz7S+GW
         IUSg==
X-Forwarded-Encrypted: i=1; AL+hErHiS4uLENmWGQeas15XvimN4xKH8vQHC+3ynC4o5NbDkr2KUaQRMqPJi5DuQllDUjZ/ojysdBBXS8RB6hj0Gw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsVm9lZ8WHMEBlPRQiDrgql6oFxiG2TztugO7ohLZT4wVHj7rj
	okORxVLfPD/no05o2bgWuFNwbTCwuhuSMfNacv4x8C8Fo7XlA1hVsjWt
X-Gm-Gg: AZFdTZd28IhMjvM0+B2rXgXLOdbQL478XjLEfdrNM39CuN7Q04eHj+LQoneVeuGIGU7
	NN0mtiK/Xqyc8/HdIUdZu0893zLrA5upN2RctrKAjqxN0O89omvEAtNOB7qSoAajDp0wa9DZ1oW
	RHI2Kk83lTVxb2CtJV6vbn+VANLOyVReuIzRdWJAAkRE3ShMtWGGy1JQ1ON2cfKxTNd5Q205tcr
	sUzt8AA3umCqK3VKU8Nb4/sEuuFbZ5bMaclrWmLYan0r/qbahGVUUO5N8seIcnMcQz2nUIND16U
	ZFc100y+H0D7khhFRgUKqAGUOehSFtlOjXFa4JdCDPB2MtdS/iLMn2O9svmgW4FSU5JUhPOXbCB
	dTvXRppFCPDAi1a7ZZvpIExVLAWVKhGz6iMkBga6V+bma1MK9yFbE1R5+OErTcD8iDeXNNQmVi1
	6cgZEozjHlSTUEn5VT/hZniO6WhPjsbqu9Sj481QTdS2gyhUsHsL2IILzQl3twCXVFTYiCUVaRu
	BYSGZ9SnDLyI5iQMaRwxVXGlUCGUqeap+vQdENDPrJzRdZ/xBJ2L7kuyBqI3Q5sVbOCNneYeqPJ
	EtNsU/aBHCjXyjrmbfdWzGHCYlARSXCKYirUeTTpbUO9nzRt9VMQGKkhW09lcsskm+otKHacqYg
	4BmFvaBeZm+M7RmVk7kWjtw==
X-Received: by 2002:a17:90b:2681:b0:3b9:5ce0:fe90 with SMTP id 98e67ed59e1d1-3bbbbbc887dmr14536624a91.64.1798457022639;
        Mon, 28 Dec 2026 03:23:42 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:23:42 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v2 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Mon, 28 Dec 2026 19:23:02 +0800
Message-Id: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On arm64 servers running Linux mainline (v7.4-20045-ga79543c10b20, commit
a79543c10b20) with the Buddy hardlockup detector, SDEI cross-CPU NMI
service (drivers/firmware/arm/sdei_nmi.c), and SBSA GWDT resume WOR
restoration (commit 2c79eb9cc6b6 ("watchdog: sbsa_gwdt: restore WOR on
resume")), several structural blind spots and lifecycle gaps remain:

  - Touch livelocks: IRQ-disabled loops calling touch_nmi_watchdog()
    can blind the hardlockup detector indefinitely.
  - Virtualized guests: arm64 lacks kvm_check_and_clear_guest_paused()
    and can emit false-positive lockups after host steal bursts.
  - Panic/kdump window: hardware watchdogs such as sbsa_gwdt lack
    WDOG_STOP_ON_PANIC to avoid resetting the machine mid-kdump after
    a kernel panic.
  - CPU hotplug stalls: wait_for_ap_thread() waits indefinitely without
    reporting the stuck cpuhp step name or dumping the wedged AP stack.
  - PMU counter contention: pinned userspace cycle events can steal
    PMCCNTR_EL0 when CONFIG_HARDLOCKUP_DETECTOR_PERF is enabled.
  - Idle / nohz_full blind spots: remote hardlockup reports omit target
    idle/tick context, and isolated nohz_full cores lack a zero-jitter
    external heartbeat watchdog.

This v2 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 12
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

Changes since v1 (addressing Sashiko AI review feedback):
  - Patch 1: Default watchdog_touch_budget to 0 (opt-in) to preserve
    the legacy touch_nmi_watchdog() contract; scale the budget by
    watchdog_hardlockup_miss_thresh so buddy and perf modes align;
    avoid 3x hardlockup_count inflation after exhaustion; clear
    watchdog_hardlockup_warned on touch recovery/grace handoff; remove
    remote touch_consec write race; pass sampled hrint to update_reset;
    use SYSCTL_ONE_HUNDRED.
  - Patch 2: Provide arch/arm64/include/uapi/asm/kvm_para.h instead of
    generic-y wrapper; guard with CONFIG_PARAVIRT; call
    paravirt_steal_clock() for Xen compatibility; initialize/reset
    per-CPU steal baseline at CPU online/down_prepare under
    local_irq_save(); require >80% steal burst (overflow-safe) so
    moderate overcommit does not mask real stalls; reset only local CPU
    watchdogs to avoid O(N^2) resume storms; re-touch once after
    jiffies advances past the pre-pause value so wq_watchdog_touch()
    does not record stale jiffies.
  - Patch 3: Separate WDOG_ATOMIC_PANIC_STOP from WDOG_STOP_ON_PANIC so
    watchdog.stop_on_panic=1 never invokes sleeping/locking ops->stop()
    callbacks; register panic_nb at priority INT_MAX; set
    WDOG_HW_RUNNING before ops->start() and check
    watchdog_hw_running() || watchdog_active() in panic stop to close
    start/stop transition windows; clear WDOG_HW_RUNNING before
    ops->stop() matching watchdog_stop(); log effective
    WDOG_STOP_ON_PANIC status in sbsa_gwdt_probe().
  - Patch 4: Re-read cpuhp_ap_timeout inside the loop with overflow-safe
    clamping; guard trigger_single_cpu_backtrace() on cpu_online(cpu)
    and cap retries to 3; also dump st->thread via sched_show_task();
    annotate st->state read with data_race().
  - Patch 5: Make reserve_cycle_for_watchdog read-only (0444); gate on
    arm_pmu_irq_is_nmi() and presence of GP counters; use
    !is_default_overflow_handler() and permit PERF_TYPE_RAW cycles
    (nmi_watchdog=r11).
  - Patch 6: Decouple nohz_full heartbeat monitoring from
    watchdog_timer_fn() and CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
    into an on-demand 1 Hz delayed_work under CONFIG_LOCKUP_DETECTOR so
    polling works independently of sample_period/watchdog_thresh and
    runs in process context (avoiding hardirq backtrace stalls and
    32-bit jiffies wraparound); track registered CPUs in a
    hotplug-gated cpumask with unified lock ordering; use per-CPU
    WRITE_ONCE() instead of atomic64_inc(); guard KUnit-only helpers
    with #if IS_ENABLED(CONFIG_KUNIT) for CONFIG_KUNIT=n + -Werror
    builds; add proc_watchdog_nohz_thresh() to rearm/cancel on writes.
  - Patch 7: Update KUnit tests for v2 overcommit, atomic-stop, and
    raw watchdog cycle event checks.

Architecture compatibility:
  - Baseline: complies with the arm64 single-image model and runs on
    ARMv8.0-A and later without compile-time architecture version gates.
  - FEAT_PMUv3p5 (ARMv8.5+): arm_pmuv3 probes 64-bit counter support at
    runtime via armv8pmu_has_long_event(). On pre-ARMv8.5 PMUs, standard
    CPU_CYCLES events fall back to 32-bit GP counters while 64-bit
    direct user-access cycle events return -EOPNOTSUPP/-EAGAIN rather
    than truncating; arm_pmuv3.reserve_cycle_for_watchdog=0 restores the
    legacy PMCCNTR_EL0 allocation policy if needed.
  - PV_TIME_ST / firmware / GIC: kvm_check_and_clear_guest_paused()
    short-circuits via static_branch_unlikely(&paravirt_steal_enabled)
    on bare metal or hypervisors without SMCCC PV_TIME_ST. GICv3
    Pseudo-NMI, EL3 SDEI v1.0, and SBSA GWDT are probed/enabled on
    demand and do not block platforms lacking them.

Testing:
  - Build: arm64 cross-compile with KCFLAGS="-Werror" passed for all
    modified translation units under both CONFIG_KUNIT=y (buddy and
    perf detector configs) and CONFIG_KUNIT=n.
  - KUnit: watchdog-hardlockup-debug suite passed 12/12 on QEMU arm64
    (pass:12 fail:0 skip:0 total:12).
  - Fault injection: QEMU arm64 EL3/SDEI/SBSA-GWDT fault-injection
    scenarios verified touch-budget exhaustion & zero control,
    no-pseudo-NMI buddy+SDEI, nmi_watchdog=0 sysrq/GWDT, nohz_full
    heartbeat stall, PMU pinned-buddy & perf cycle-counter reservation,
    early-boot GWDT handoff, cpuhp AP stall backtrace, suspend/resume
    GWDT, panic stop_on_panic + ramoops, DAIF.I SDEI penetration, and
    all-CPU freeze WS0/EL3 FIQ/BERT recovery.
  - Static checks: scripts/checkpatch.pl --strict (ignoring
    FILE_PATH_CHANGES) passed with 0 errors, 0 warnings, 0 checks;
    scripts/kernel-doc -none reported 0 warnings.

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  48 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  32 ++
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  33 ++
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |   2 +
 arch/arm64/kernel/paravirt.c                  | 151 ++++++
 drivers/misc/lkdtm/bugs.c                     | 103 +++++
 drivers/perf/arm_pmuv3.c                      |  53 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              |  75 ++++
 drivers/watchdog/watchdog_dev.c               |   4 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  23 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  30 ++
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 118 +++++-
 kernel/watchdog.c                             | 416 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 521 ++++++++++++++++++
 lib/Kconfig.debug                             |  14 +
 22 files changed, 1639 insertions(+), 31 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0
