Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437417;
	b=vuzxYTPu28WoLm3yzZSpU1AiQbiCJRorwNvNnjT5r0CXpZZ6keXB4tCq4GczVVM+7Ksu
	 AfX9ReNQiAytxi3/ueVqc7/YdPemFH6fySJVQkExCmlV2GAC+Nw3as0cPHQz1iAWHJIRK
	 h4uvAGkfL2t/gB/01Xdctdc1u02zIYRDtuR6bGknDZYn5d782KpnaMN7K4vjpKcq4wNf0
	 z1yGTkX8bQqRt6AZy8nfaxOdUw8Olkn8ZnviORwWwjtI48dCBAvG1ah0hW0FWZtXgTWqS
	 gc2nupkO9OLBElkzjKMFz+l5GSbEyIXvws+vZEegmFzLqK0SFZN1xS5HGUdCw2Nx0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2WCjlRwKBktbkuUpf4W4o/c5c2H0brmaiL76kQOcbl4=;
	b=PyGEl+CStcUzDYCUYxIVDwV3nXL5JA29PQ3I8E/5XZ0Vp439ULbyEqgjAL1LZtA3AYMc
	 qGRcfuBdOFpmE2VOfN7PVe05DpWR/SB2kpU5BSDP3Iy0k+pnL2MSwPzeb2i5dcfvjHKn2
	 We/87jM10uc3L6imfhNpTFlUgckKZOrv7fXIJ+UZrFWBMA8G9Kgc01MCF+qTzVsr6ZRJH
	 5GQ5r8X2q/+Kp/XFz6QDgkvp2sxsM+qL1btfCXpHF5hZVE8CubxzGyPp7CNcLqQ33sYcO
	 ncJrhlCb3MExWUIKWVT6oypLXs+wvWDQv7ttWfZVcYT2D5tIaQJn0l+Kk8N7pf+WYTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E722A606A685
	for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 05:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E722A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f715e64388so29783625ad.0
        for <linux-watchdog@vger.kernel.org>; Sun, 27 Dec 2026 21:56:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437416; x=1799042216;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WCjlRwKBktbkuUpf4W4o/c5c2H0brmaiL76kQOcbl4=;
        b=qPtF1invle8Oo2Gu51vMo0SzbMeyfVJoXuS1L2ZulB6Wn3RGDw+7ETdCbiqFx1Zilo
         8QW/NhCXkSqg/bNvQC+AdssSvf74jPAOZwDkhqEk44qer/lbHxayc6z/ljFjBhTQH1gt
         qOUuWKlEUr8GorJLm9PVgkE2IWB10g1kifAFq5WFfvxuHhPFxV5SzNuQf82H1R50yz/V
         +fBrSFtHu6O3xrNzOUDhzWZdQCH+gp22AKymAJ6zm/TxdN34StvpI8IXKSwfiO8Kf613
         MeZOsTdiDnVBD22aJC5ucaA7qHG5Z4wlRpkSTe39K7QDlLaUKLXSXPjvE/WgjPbtVX2Q
         LgMQ==
X-Forwarded-Encrypted: i=1; AL+hErFc78dHfjrP9yqHg73ePvq7R6BBNGBpLlcIWmJIl8b1wBbzPs8Ljf+rVN7irP7AoE0HNBgHvCHaouCkLiXFeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdh/J+blrIlQmP8ph1RHpUIl66k8+vthIk5+b0jrfLBvt1elul
	3jAS3x/6jaNWoNXRRrGlsE0sG318qHwPJaC0W877jeS1mbkOMh9iK9TP
X-Gm-Gg: AZFdTZcCWg1EtVp4E48WRRVqANwZ0ujf3kE61Uck6+r/1ZQRVUXd/Ba08mkxRFzAird
	Q3qBjfdPpiVKYCkUeG2N12b0UA3SqqQ1VMX1kwqQ2gpAO64yehA+jfr3UekCugzDMxeBnHG0KBv
	78Z6lfFqsWeiu0m3FaJYScYQBTH0EuvCZUD7dqxg0zJgZIW21yFd7Eh3fbviGaU30NBqBizD2zz
	vXpDwhM+j1kBC6zTUJOK1MY5QAf+e6s2p/aWVWqP9hZLIhBYIDFgS+OuJk66JHIaoHwtSN0nOwD
	zrx060T6ygDULnZAGjW5ZWZuiEbV5CqySnVT8RHpgHcQk5i9HyZdslPE1zdXUzcqW2ufH1jb29P
	Ihd+Kc6QG0JlcasnAXLuvBrzlUZUlPgXoOFCOCWpajiduR+L8+LVc0TlW3HbPlurJIYFtjF9iTZ
	T4DR61CQUFee7AxmNbw6RnJYFYKfRl930KFpsxbTcEgzjB5a/QI9zRTYmU9TsCFjP607Y+PL5wE
	Z0SzowkbV3A+fkHcwUxj6SGpiy7nThRkkWY6tv4e09Zbua9j7H4LenPNvrlpJesyRbGte9QnZ8/
	jofnPECmXpcpi1u0cJIrpV+BHIGi03cJwXv+4YzTsTzwrv8yVhJoBydCL1Ojk+o60syvbXxhfAR
	o
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr15341580a91.30.1798437415960;
        Sun, 27 Dec 2026 21:56:55 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:56:55 -0800 (PST)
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
Subject: [PATCH 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Mon, 28 Dec 2026 13:56:39 +0800
Message-Id: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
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
    and can emit false-positive lockups after host pause/steal bursts.
  - Panic/kdump window: hardware watchdogs such as sbsa_gwdt lack
    WDOG_STOP_ON_PANIC to avoid resetting the machine mid-kdump after
    a kernel panic.
  - CPU hotplug stalls: wait_for_ap_thread() waits indefinitely without
    reporting the stuck cpuhp step name or dumping the wedged AP stack.
  - PMU counter contention: pinned userspace cycle events can steal
    PMCCNTR_EL0 when CONFIG_HARDLOCKUP_DETECTOR_PERF is enabled.
  - Idle / nohz_full blind spots: remote hardlockup reports omit target
    idle/tick context to flag illegal WFI hangs, and isolated nohz_full
    cores lack a zero-jitter external heartbeat watchdog.

This 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 12
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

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
  - Platform & configs: qemu-system-aarch64 8.2.2 (virt with EL3 SDEI
    v1.0 / PV_TIME_ST and sbsa-ref with SBSA GWDT) across Buddy+SDEI,
    Perf+GICv3 Pseudo-NMI, nmi_watchdog=0, and nohz_full=2-3.
  - KUnit: watchdog-hardlockup-debug 12/12 passed.
  - Fault injection (LKDTM + QMP):
      * touch_nmi_watchdog() livelock caught at budget=2 (0 alerts at
        budget=0 legacy control).
      * PV_TIME_ST + QMP stop/cont VM pause suppressed false lockups.
      * sbsa_gwdt WDOG_STOP_ON_PANIC prevented hardware reset during
        panic (wdt=10s < panic=15s) and preserved ramoops across reboot.
      * cpuhp AP stall reported the exact step name at 3s with an SDEI
        backtrace and completed cleanly once unblocked.
      * arm_pmuv3 PMCCNTR_EL0 reservation kept 4 concurrent userspace
        pinned cycle events working via GP counter fallback.
      * Illegal WFI, PSTATE.I=1, and nohz_full heartbeat stalls were
        detected with accurate SDEI cross-CPU backtraces.
  - Sanity performance check: 5 interleaved A/B QEMU TCG runs (base vs
    patched) across getpid, clock_gettime, pipe context switch, 4-vCPU
    compute, perf_event_open(CPU_CYCLES), and CPU hotplug completed
    with 0 errors and no measurable regression; all added logic sits on
    0.25-1 Hz slow paths or behind static branches. In-kernel
    microbenchmark medians (debugfs watchdog_bench): touch_budget_allow
    123.94 ns/call, kvm_guest_paused 3882.08 ns/call, nohz_hb_kick
    183.64 ns/call, nohz_hb_check_one 111.41 ns/call.
  - Static checks: scripts/checkpatch.pl --strict passed with 0 errors,
    0 warnings, and 0 checks (except the 2 expected FILE_PATH_CHANGES
    MAINTAINERS notices for newly added arch/arm64/include/asm/kvm_para.h
    and kernel/watchdog_kunit.c); scripts/kernel-doc -none reported 0
    warnings.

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

 .../admin-guide/kernel-parameters.txt         |  46 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  28 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 ++
 arch/arm64/include/asm/paravirt.h             |   7 +
 arch/arm64/kernel/paravirt.c                  | 110 ++++
 drivers/misc/lkdtm/bugs.c                     | 103 +++++
 drivers/perf/arm_pmuv3.c                      |  41 +-
 drivers/watchdog/sbsa_gwdt.c                  |  10 +-
 drivers/watchdog/watchdog_core.c              |  62 +++
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  18 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  15 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 102 +++-
 kernel/watchdog.c                             | 326 +++++++++++-
 kernel/watchdog_kunit.c                       | 485 ++++++++++++++++++
 lib/Kconfig.debug                             |  14 +
 19 files changed, 1397 insertions(+), 26 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0

