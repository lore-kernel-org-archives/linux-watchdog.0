Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457049;
	b=Z8aQ0vda9mnTvX4lT4fcFlB4sq70E8T2AtoDvJXDrrVhzy3+IzdjNZbTT5JZhZLiosOj
	 24yXxlzGRsgkDXeBJ/dYEbAsCG2GXKgQm33t+vP85kELw1JrW3SPhNxYOBk3X/jS8cooL
	 Cja7kp3KdYqsLvoJqBfDw4u5DsGsxlAeOQeqLVPnungpWkbqLD72vajqLGEC+w84zgvqe
	 yF2VkduQHF8SbYShDTlUbiLLEfbWZhmbDBdr0o4wbc0IKvnOSIloaXbSsyxCpjrknbzsm
	 Yqwmsp9J15qXTv+5HVkLP7gyJBFts5xMEcicncm+eH07WORBagaHwAu+ntM+SRbLgWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457049;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r5+lQ6rzfOO1vFN+zU+slN+SnxS8PmD4XGtv0aExqTg=;
	b=X0snlJrjiF4QOoivWS3kEJ5r9n5eFo9ycPcLo/guQqTHRtPVYJArb4pohNaXpQ6kWqrn
	 104J99KoB3SjXP0PEwAHwvNQTuqqfEdU2PYDh1IUSiIRBoTb5Bz2SL24+x1yMucERm4wB
	 4951dGnO56Wmt1bHzYQMB+3E7mn75X3+VL4Hk+eV1x3B98A9G++VO5ftClKbUmlmMxS6F
	 Xxa4yoTEn5qGbtg1fZqnj2/DIpD7NpqgA7h3q7nkRV/YRqRhi3/rsGmhsg01SUXeqRiXX
	 ZchHbeK8YqolHjDP2k4wCv1SiPnM4pT7bh5/03gG8xGXXSEHkjfaDODMoXGpo/FrPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCA0606A685
	for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 11:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCA0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3163436a91.3
        for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 03:24:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457048; x=1799061848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5+lQ6rzfOO1vFN+zU+slN+SnxS8PmD4XGtv0aExqTg=;
        b=bwCRh+hICvleCAZ2VEoQL3WPtFNJkyKH/CCqw46ub+qyDEr1mokPlKFQ7840pSfZtl
         EthCbJlzAm8tpxkd8fvh0Q4x/TaJwDnUw3auGe/HNl8HCPwEiTUI3cZ3z5lCuzd/imT3
         2/iNsmfxett1r57qyam8wz3eM/Z+9EyKnq4W3ot9W10KvF5jLQSmSXdhEwqAhYF7JNEv
         ieyBU4sISvaE4pguiS50aqd5vJsEWhaW2eGLrceC6tAbgKZPTLo/uUhZRho3q9fJcJZL
         XM+Sk36ZTWKniKaN0T+1AEmYbpe9Fm6V75HeIObVzt811o7Qx2CUCjhjWsaHvgA4oqNJ
         aYwg==
X-Forwarded-Encrypted: i=1; AL+hErGFHL2jP/iPa4aSB0YgAko1gkF28EOmqIrsdsYc6jCR9ce+yhaVir4JdEE3JhrCSAZ9ramaZBMtT8/94gO9QA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHj5ZIz2sN3zTksDRGa0mxX7suhaedcL530iLw4Aq3hd6hq9ixV
	TR69sr9ttLYrKIWjeT7BWThuQZks/MXCwpYXZ0BfwdjpRGS0f/DRzF2e
X-Gm-Gg: AZFdTZfK7Xt/vLaRw4AfSZp4uH/O/962nbgH18VfzeUYEMsEdWr+NPmQ26/Rzm8b1pO
	TImy9qmaZwoK3Gu/lVGDKHtPqrkJBn4Xdbe6Dae7mchVuJlyRzq8SMKPDvlNm9+/sfI9VqwlS1+
	Cusq2rPYOXtZqDC3pM6IeDnRgE4AHNyhooGGC+SToPVcBvpkA3EC+Yxd/ODAD6ojaY6juhnN6op
	H4ARerv1plEKR7mwsIWpGpiDeYvOvW7RZ1wadotnzwZGvZ0MXDrqjnWMuus6XgHMNglx2v3Qr2Y
	sIjJtGiCxvtV7Yy7ntZm8yjZxpBFCV1iFNY+udIWseiTfgafB/M3i/KKquw3xW9Qv3As/w38REC
	R49NYEtwx6lfaHwXTaqtVJPXwygkdjtcS1kYOkgjuNHNhCFY7sCqFbmuTxT2HwIqnf/7EZ6fSo5
	TGTq1yHzU/trGxvhChRenO21MN2aRulhZ4DtP+zcTrX3ovyl/FGmB534aAJVk+Vq+PXPZ2mRuSz
	zjc/+NoXvbbk7aCbMG0l4XRfG/5XxW9/92wjfeBLQBMpmN3rbD/LQt9TE7mk+Q9qWzUNiH0/nRb
	G3DTUPunl9moL0fRNJUfJ/LsaLbt7P1jsAn0mLDgFItPSkKfHR1gIBAJBFd2wyZa9B/tn4Rk4aS
	s
X-Received: by 2002:a17:90b:2e52:b0:3b9:91c1:dd97 with SMTP id 98e67ed59e1d1-3bbbb7dc541mr15372824a91.56.1798457048010;
        Mon, 28 Dec 2026 03:24:08 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:24:07 -0800 (PST)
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
Subject: [PATCH v2 1/7] watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks
Date: Mon, 28 Dec 2026 19:23:03 +0800
Message-Id: <20261228112309.71726-2-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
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

Currently, if kernel code loops with interrupts disabled while
repeatedly calling touch_nmi_watchdog(), watchdog_hardlockup_check()
unconditionally resets hrtimer_interrupts_saved and returns without
ever reporting a hardlockup. This creates a livelock blind spot where
the detector appears active yet remains blind to stuck slow-path loops.

Introduce a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec) bounded by a new sysctl
/proc/sys/kernel/watchdog_touch_budget and boot parameter
watchdog_touch_budget= (range 0..100, default: 0 to preserve legacy
unlimited touch_nmi_watchdog() semantics opt-in). When set to a non-zero
value, exemptions are scaled by watchdog_hardlockup_miss_thresh so the
budget measures full watchdog_thresh intervals consistently across both
buddy and perf detectors, and active KGDB debugger sessions remain
automatically exempted. The counter resets whenever real
hrtimer_interrupts progress is observed. Once consecutive exemptions
without hrtimer progress exceed the budget, log exhaustion and proceed
directly to standard hardlockup reporting and stack dump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   9 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  17 +++
 include/linux/nmi.h                           |   4 +
 kernel/watchdog.c                             | 141 +++++++++++++++++-
 4 files changed, 166 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 674db46c694d..a8a29f046812 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8615,6 +8615,15 @@ Kernel parameters
 			disables both lockup detectors. Default is 10
 			seconds.
 
+	watchdog_touch_budget=
+			[KNL]
+			Format: <uint>
+			Maximum number of consecutive watchdog_thresh intervals
+			exempted by touch_nmi_watchdog() without any hrtimer
+			interrupt progress (0..100, default 0). Setting 0
+			preserves legacy unlimited exemptions; applies when
+			CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER is enabled.
+
 	workqueue.unbound_cpus=
 			[KNL,SMP] Specify to constrain one or some CPUs
 			to use in unbound workqueues.
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..50b3ca72c473 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1741,3 +1741,20 @@ is 10 seconds.
 
 The softlockup threshold is (``2 * watchdog_thresh``). Setting this
 tunable to zero will disable lockup detection altogether.
+
+
+watchdog_touch_budget
+=====================
+
+Maximum number of consecutive ``watchdog_thresh`` intervals that
+``touch_nmi_watchdog()`` may suppress without observing any hrtimer
+interrupt progress on the target CPU (available when
+``CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER`` is enabled). Setting a
+non-zero budget prevents buggy IRQ-disabled loops that repeatedly call
+``touch_nmi_watchdog()`` from blinding the hardlockup detector
+indefinitely.
+
+The counter resets automatically whenever hrtimer interrupts advance.
+Valid values are 0 through 100 (default: 0). The default value 0
+preserves legacy unlimited exemptions; KGDB debugger sessions are
+exempted automatically.
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..805449f1fa79 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,6 +99,10 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
+				 unsigned int budget, bool in_debugger);
+#endif
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..a323597bae13 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -17,7 +17,9 @@
 #include <linux/irq.h>
 #include <linux/irqdesc.h>
 #include <linux/kernel_stat.h>
+#include <linux/kgdb.h>
 #include <linux/kvm_para.h>
+#include <kunit/visibility.h>
 #include <linux/math64.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -142,11 +144,39 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 
+/*
+ * Maximum number of consecutive hardlockup watchdog_thresh intervals exempted
+ * by touch_nmi_watchdog() without any intervening hrtimer progress.
+ * Default 0 preserves legacy unlimited touch exemptions (opt-in).
+ */
+static unsigned int __read_mostly sysctl_watchdog_touch_budget;
+
+static int __init watchdog_touch_budget_setup(char *str)
+{
+	unsigned int val;
+
+	if (!kstrtouint(str, 0, &val) && val <= 100)
+		sysctl_watchdog_touch_budget = val;
+	return 1;
+}
+__setup("watchdog_touch_budget=", watchdog_touch_budget_setup);
+
+static inline bool watchdog_kgdb_active(void)
+{
+#ifdef CONFIG_KGDB
+	return atomic_read(&kgdb_active) != -1;
+#else
+	return false;
+#endif
+}
+
 static DEFINE_PER_CPU(atomic_t, hrtimer_interrupts);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_saved);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_missed);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_warned);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_touched);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_buddy_grace);
+static DEFINE_PER_CPU(unsigned int, watchdog_hardlockup_touch_consec);
 static unsigned long hard_lockup_nmi_warn;
 
 notrace void arch_touch_nmi_watchdog(void)
@@ -164,13 +194,24 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
 
 void watchdog_hardlockup_touch_cpu(unsigned int cpu)
 {
-	per_cpu(watchdog_hardlockup_touched, cpu) = true;
+	/*
+	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
+	 * reset on the next buddy check without consuming the target CPU's
+	 * touch_nmi_watchdog() livelock budget.
+	 */
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
 }
 
-static void watchdog_hardlockup_update_reset(unsigned int cpu)
+static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
 {
-	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+	per_cpu(watchdog_hardlockup_warned, cpu) = false;
+}
 
+static void watchdog_hardlockup_update_reset_hrint(unsigned int cpu, int hrint)
+{
 	/*
 	 * NOTE: we don't need any fancy atomic_t or READ_ONCE/WRITE_ONCE
 	 * for hrtimer_interrupts_saved. hrtimer_interrupts_saved is
@@ -180,11 +221,19 @@ static void watchdog_hardlockup_update_reset(unsigned int cpu)
 	per_cpu(hrtimer_interrupts_missed, cpu) = 0;
 }
 
+static void watchdog_hardlockup_update_reset(unsigned int cpu)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+
+	watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+}
+
 static bool is_hardlockup(unsigned int cpu)
 {
 	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
 
 	if (per_cpu(hrtimer_interrupts_saved, cpu) != hrint) {
+		per_cpu(watchdog_hardlockup_touch_consec, cpu) = 0;
 		watchdog_hardlockup_update_reset(cpu);
 		return false;
 	}
@@ -196,6 +245,61 @@ static bool is_hardlockup(unsigned int cpu)
 	return true;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_touch_budget_allow(bool hrint_advanced,
+						  unsigned int *consec,
+						  unsigned int budget,
+						  bool in_debugger)
+{
+	if (hrint_advanced) {
+		*consec = 0;
+		return true;
+	}
+
+	if (!budget || in_debugger)
+		return true;
+
+	if (*consec < budget) {
+		(*consec)++;
+		return true;
+	}
+
+	*consec = budget + 1;
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
+
+static bool watchdog_hardlockup_consume_touch(unsigned int cpu,
+					      bool *budget_exhausted)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned int budget = READ_ONCE(sysctl_watchdog_touch_budget);
+	unsigned int limit = budget * watchdog_hardlockup_miss_thresh;
+	unsigned int *consec = per_cpu_ptr(&watchdog_hardlockup_touch_consec, cpu);
+	bool advanced = (per_cpu(hrtimer_interrupts_saved, cpu) != hrint);
+	bool first_exhaust = (*consec == limit);
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+
+	if (watchdog_touch_budget_allow(advanced, consec, limit,
+					watchdog_kgdb_active())) {
+		if (advanced)
+			per_cpu(watchdog_hardlockup_warned, cpu) = false;
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+		return true;
+	}
+
+	*budget_exhausted = true;
+	/*
+	 * Force immediate lockup reporting on the first check where the budget
+	 * is exhausted; subsequent checks advance at the normal miss_thresh
+	 * cadence so hardlockup_count is not inflated.
+	 */
+	if (first_exhaust)
+		per_cpu(hrtimer_interrupts_missed, cpu) =
+			watchdog_hardlockup_miss_thresh - 1;
+	return false;
+}
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -207,15 +311,24 @@ static void watchdog_hardlockup_kick(void)
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 {
 	int hardlockup_all_cpu_backtrace;
+	bool budget_exhausted = false;
 	unsigned int this_cpu;
 	unsigned long flags;
 
-	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+		per_cpu(watchdog_hardlockup_warned, cpu) = false;
 		watchdog_hardlockup_update_reset(cpu);
-		per_cpu(watchdog_hardlockup_touched, cpu) = false;
 		return;
 	}
 
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
+		if (watchdog_hardlockup_consume_touch(cpu, &budget_exhausted))
+			return;
+	}
+
 	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
 					1 : sysctl_hardlockup_all_cpu_backtrace;
 	/*
@@ -246,6 +359,11 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	if (per_cpu(watchdog_hardlockup_warned, cpu))
 		return;
 
+	if (budget_exhausted)
+		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
+			 smp_processor_id(),
+			 READ_ONCE(sysctl_watchdog_touch_budget), cpu);
+
 	/*
 	 * Prevent multiple hard-lockup reports if one cpu is already
 	 * engaged in dumping all cpu back traces.
@@ -299,6 +417,7 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
+static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -938,6 +1057,7 @@ static void watchdog_enable(unsigned int cpu)
 
 	/* Initialize timestamp */
 	update_touch_ts();
+	watchdog_hardlockup_reset_touch_state(cpu);
 	/* Enable the hardlockup detector */
 	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED)
 		watchdog_hardlockup_enable(cpu);
@@ -1282,6 +1402,17 @@ static const struct ctl_table watchdog_sysctls[] = {
 #endif /* CONFIG_SMP */
 #endif
 #ifdef CONFIG_HARDLOCKUP_DETECTOR
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	{
+		.procname	= "watchdog_touch_budget",
+		.data		= &sysctl_watchdog_touch_budget,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE_HUNDRED,
+	},
+#endif
 	{
 		.procname	= "hardlockup_panic",
 		.data		= &hardlockup_panic,
-- 
2.32.0

