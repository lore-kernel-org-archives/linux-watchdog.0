Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498596;
	b=qgxurxu1qm6+lV52/xjq6dEpWd6JkQXKUc2MXMYC2Dsfm5fCMUBMtSB+9tcaLA58gKbD
	 l+BdHEoGZIQbceLjiUKWNdm+H+kjCPZL/z6MZvft2RZUh/kP880t83jaLuKhkBifUQamX
	 n6H4CQqrTdXSmBA+wSltTXWZRkZxLl+TgM2R0gnwRpXB/1qxVs87gIoLOJe2JUHn3qAri
	 nYg/3ttuAO9mR1BaQqgQOdsXO6wQ/5/mtrsJJUZhqVcDzvaVcd3bH9iGSyzNXLGTj0nX0
	 kx5L+zc2ltTCVcs9x8AeIS19+1g7WUd/3Yggu/Km3WhhR+Nl8qx8ZFDSVhMB91TWFtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498596;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+/sl7wljg2w1lYGYa1zWHySQmWulEa/cxkawN9oWE0o=;
	b=xkqBCAbrBBWgczbfJvYqOTSArGIX87XTnzWRSaSAte9Lnp6epeYwChN9m7ce0Ng0v5qI
	 p4OVR7xcMPGdZpCWgBeqDBXnIQMdSoZh79McF6BTUq96o7r4nDD2bC8yqX90ev7U1oc/h
	 SBfBrjx1REpD34XY5w/IBYgzhjY9njX8S78vA0hG8cFi8AICjSxFvw1w1ZtXVAUzb2OWc
	 6jnn+UERoo7KnGkGAbJr/gI3jvFjTdDAklKokPtsKEO60SLhVzqt3i1YJxvRkKIu4FVZ4
	 RAWnGDHiN9GlcAFuvCGXpRD2E++fBE8rUnepLrXlVn53gwOqXhlHKfgKQaFhAFLVq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1003C606A685
	for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 22:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1003C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f5a03b2257so35825235ad.2
        for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 14:56:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498595; x=1799103395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/sl7wljg2w1lYGYa1zWHySQmWulEa/cxkawN9oWE0o=;
        b=xALj0oc1WjNVAWwnrxfMt9H7FS1SprCemtSDkTMbMJ1+AdtqAwsTM7AopE3RECkbIi
         tDR1daAHDqZJizxo8m0YDrH9mZYlhX0Aa4wTr11C2hXt6OnIdCmceDBsSqM+biPAQ6+z
         XnYc2iFeLO1l/908iGSwnAjJ8aYDy0tbTxMXQAbXQd6s71NoBVmn0IIcQRgPcEt07pqR
         oLSlvYoAYAyNslPNYQYvh8HmXF4W2uOFisxFK2pgrcD+AJtQx6oeQm9eWV9fgOSUBTap
         Nq5QEwnypp38F7eBqDczWh09xg8LtonSZhU8C0j6RIX4zwgGgp6qhxlGOoHzYyzb96+K
         pj/w==
X-Forwarded-Encrypted: i=1; AL+hErHF6o720/QCe0pBHrVhGzgVBa+jz9YggW4/JNj1zRX1DWq5MEoOm91dN8ZkJsm5uCGhPFoBzagaVWFoRt+3Eg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGeV7BUVxX9LkJqKJ6bLnA2ZGQCkicNOtERHp0s6nq7R3kaMqrU
	RXiVza0vVCPjFGuQdjRVEudY2lXr7kK6iO3v+16lMsTD3tNKC83MmyE7
X-Gm-Gg: AZFdTZeN/wM3+2NYjJP/7C1mJq6ByJbqAfTwutbrW+LPRfD5naRpulc4yjniL9NkMme
	jqccX5+V6Fd5fC+xJ2nL0eSj7lTw4Fc+Ca/s6hHDxvGJLXywcz2kGZ2UoDhkZ6OJphinqVU0Xj0
	9lQ4R2peQkCZtszCAm96rMBsHnwB47gOsEHtk5Im3PzHZHHGWZqJDaGB/BtzAPfz6AK4gUCRid+
	lDcFA/d/l/17AuMVl2FyP/349/oPK7UuxrksOZnF+2don66NkQM+kfdlCRXlRVLOZJgkVQhqKbr
	2N4HAVBFVjdK7VLOIZkqpgey6mFDVU2F29spboX9a1yBM2uJjjvXZdPEXtypPnOPJhHZBkTncJX
	h/ASDL3LDz8etq2k1RgXQOq+U9VAWSy53UpRnjn1G4vDHfctFardAPEyINStzrZZ39jq4kCBdNW
	eHP9H/gCaTBrc1p2g7Nztp10rhNz6zlw7/foMhns512jIDKY3fdoeXpl5npqqhVOH9pImVVO4xJ
	TUqIKYWlYqOTivq15fhOFPIjB6njSHKVEqsehp3f8sTRhJJwpZ+5wPs04GRuu9Q6ymaQFeEDpfo
	1BEgqjX8A9v7nTOWd/7U8uSykAr107+1noqaTLozjl2Ftn3n3kaBegI+q3zdoELHqhHXtS99eDN
	t
X-Received: by 2002:a17:903:1a4e:b0:2f5:9f8e:73a2 with SMTP id d9443c01a7336-2f7722ffbe4mr169957845ad.9.1798498594827;
        Mon, 28 Dec 2026 14:56:34 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:34 -0800 (PST)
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
Subject: [PATCH v3 7/7] lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injection tests
Date: Tue, 29 Dec 2026 06:55:12 +0800
Message-Id: <20261228225512.92926-8-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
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

Add per-patch KUnit unit/white-box tests and deterministic LKDTM
fault-injection triggers for the arm64 hardlockup blind-spot
mitigations:

- kernel/watchdog_kunit.c (CONFIG_WATCHDOG_KUNIT_TEST): 11 KUnit unit
  and white-box tests covering Patch 1 (touch budget saturation and
  runtime increase), Patch 2 (arm64 PV_TIME_ST threshold & pause
  detection), Patch 3 (WDOG_STOP_ON_PANIC policy & atomic panic stop
  handler), Patch 4 (cpuhp stall state & step name resolution),
  Patch 5 (arm_pmuv3 watchdog cycle counter filter), and Patch 6
  (nohz_full per-CPU heartbeat FSM & APIs).
- drivers/misc/lkdtm/bugs.c: add HARDLOCKUP_TOUCH, HARDLOCKUP_DAIF,
  HARDLOCKUP_WFI, HARDLOCKUP_ALLCPU, CPUHP_AP_STALL, and NOHZ_HB_STALL
  crash types.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 drivers/misc/lkdtm/bugs.c | 139 ++++++++++++
 kernel/Makefile           |   1 +
 kernel/watchdog_kunit.c   | 452 ++++++++++++++++++++++++++++++++++++++
 lib/Kconfig.debug         |  15 ++
 4 files changed, 607 insertions(+)
 create mode 100644 kernel/watchdog_kunit.c

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef89a8..d6dfec937d9c 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -7,9 +7,13 @@
  */
 #include "lkdtm.h"
 #include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
+#include <linux/delay.h>
 #include <linux/efi.h>
+#include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/hrtimer.h>
+#include <linux/nmi.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task_stack.h>
@@ -338,6 +342,135 @@ static void lkdtm_HARDLOCKUP(void)
 		cpu_relax();
 }
 
+static void lkdtm_HARDLOCKUP_TOUCH(void)
+{
+	local_irq_disable();
+	for (;;) {
+		touch_nmi_watchdog();
+		mdelay(100);
+	}
+}
+
+static void lkdtm_HARDLOCKUP_DAIF(void)
+{
+#ifdef CONFIG_ARM64
+	/* Mask both PSTATE.I and PSTATE.F to preserve the arm64 DAIF invariant. */
+	asm volatile("msr daifset, #3" ::: "memory");
+	for (;;)
+		cpu_relax();
+#else
+	pr_info("XFAIL: this test is arm64-only\n");
+#endif
+}
+
+static void lkdtm_HARDLOCKUP_WFI(void)
+{
+#ifdef CONFIG_ARM64
+	asm volatile("msr daifset, #3" ::: "memory");
+	for (;;)
+		asm volatile("wfi" ::: "memory");
+#else
+	pr_info("XFAIL: this test is arm64-only\n");
+#endif
+}
+
+static void lkdtm_allcpu_lockup_fn(void *unused)
+{
+	local_irq_disable();
+	for (;;)
+		cpu_relax();
+}
+
+static void lkdtm_HARDLOCKUP_ALLCPU(void)
+{
+	on_each_cpu(lkdtm_allcpu_lockup_fn, NULL, 0);
+}
+
+static DEFINE_MUTEX(lkdtm_cpuhp_stall_lock);
+static unsigned int lkdtm_cpuhp_stall_target = UINT_MAX;
+
+static int lkdtm_cpuhp_stall_cb(unsigned int cpu)
+{
+	unsigned long flags;
+
+	if (cpu != READ_ONCE(lkdtm_cpuhp_stall_target))
+		return 0;
+
+	local_irq_save(flags);
+	pr_info("CPU%u stalling inside cpuhp AP callback for 17s\n", cpu);
+	mdelay(17000);
+	local_irq_restore(flags);
+	return 0;
+}
+
+static void lkdtm_CPUHP_AP_STALL(void)
+{
+	unsigned int target;
+	int state;
+
+	mutex_lock(&lkdtm_cpuhp_stall_lock);
+	cpus_read_lock();
+	target = cpumask_any_but(cpu_online_mask, raw_smp_processor_id());
+	cpus_read_unlock();
+	if (target >= nr_cpu_ids) {
+		pr_info("XFAIL: requires at least 2 online CPUs\n");
+		mutex_unlock(&lkdtm_cpuhp_stall_lock);
+		return;
+	}
+
+	WRITE_ONCE(lkdtm_cpuhp_stall_target, target);
+	state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
+				  "lkdtm/cpuhp_ap_stall:online",
+				  lkdtm_cpuhp_stall_cb, NULL);
+	WRITE_ONCE(lkdtm_cpuhp_stall_target, UINT_MAX);
+	if (state < 0) {
+		pr_err("failed to register cpuhp stall state (%d)\n", state);
+		mutex_unlock(&lkdtm_cpuhp_stall_lock);
+		return;
+	}
+	cpuhp_remove_state_nocalls(state);
+	mutex_unlock(&lkdtm_cpuhp_stall_lock);
+}
+
+static void lkdtm_NOHZ_HB_STALL(void)
+{
+	unsigned int thresh, cpu;
+	int i;
+
+	if (!IS_ENABLED(CONFIG_LOCKUP_DETECTOR)) {
+		pr_info("XFAIL: CONFIG_LOCKUP_DETECTOR is disabled\n");
+		return;
+	}
+
+	thresh = watchdog_nohz_heartbeat_thresh();
+	if (!thresh) {
+		pr_info("XFAIL: watchdog_nohz_thresh is 0\n");
+		return;
+	}
+
+	cpu = raw_smp_processor_id();
+	if (watchdog_nohz_heartbeat_is_registered(cpu)) {
+		pr_info("XFAIL: CPU%u already has a live nohz heartbeat monitor\n",
+			cpu);
+		return;
+	}
+
+	pr_info("registering nohz_full heartbeat on CPU%u (thresh=%us)\n",
+		cpu, thresh);
+	watchdog_nohz_heartbeat_register(cpu);
+	for (i = 0; i < 20; i++) {
+		get_cpu();
+		watchdog_nohz_heartbeat_kick();
+		put_cpu();
+		msleep(50);
+	}
+	pr_info("stopping nohz_full heartbeat kicks on CPU%u for %us\n",
+		cpu, thresh + 2);
+	msleep((thresh + 2) * 1000);
+	watchdog_nohz_heartbeat_unregister(cpu);
+	pr_info("unregistered nohz_full heartbeat on CPU%u cleanly\n", cpu);
+}
+
 static void __lkdtm_SMP_CALL_LOCKUP(void *unused)
 {
 	for (;;)
@@ -894,6 +1027,12 @@ static struct crashtype crashtypes[] = {
 	CRASHTYPE(UNALIGNED_LOAD_STORE_WRITE),
 	CRASHTYPE(SOFTLOCKUP),
 	CRASHTYPE(HARDLOCKUP),
+	CRASHTYPE(HARDLOCKUP_TOUCH),
+	CRASHTYPE(HARDLOCKUP_DAIF),
+	CRASHTYPE(HARDLOCKUP_WFI),
+	CRASHTYPE(HARDLOCKUP_ALLCPU),
+	CRASHTYPE(CPUHP_AP_STALL),
+	CRASHTYPE(NOHZ_HB_STALL),
 	CRASHTYPE(SMP_CALL_LOCKUP),
 	CRASHTYPE(SPINLOCKUP),
 	CRASHTYPE(HUNG_TASK),
diff --git a/kernel/Makefile b/kernel/Makefile
index 68dd69072462..d74e368ac93e 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -143,6 +143,7 @@ obj-$(CONFIG_RESOURCE_KUNIT_TEST) += resource_kunit.o
 obj-$(CONFIG_CRED_KUNIT_TEST) += cred_kunit.o
 obj-$(CONFIG_SYSCTL_KUNIT_TEST) += sysctl-test.o
 obj-$(CONFIG_USER_NS_MAP_KUNIT_TEST) += tests/user_ns_map_kunit.o
+obj-$(CONFIG_WATCHDOG_KUNIT_TEST) += watchdog_kunit.o
 
 CFLAGS_kstack_erase.o += $(DISABLE_KSTACK_ERASE)
 CFLAGS_kstack_erase.o += $(call cc-option,-mgeneral-regs-only)
diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
new file mode 100644
index 000000000000..13bef4a243eb
--- /dev/null
+++ b/kernel/watchdog_kunit.c
@@ -0,0 +1,452 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Per-patch KUnit unit & white-box tests for arm64 hardlockup detection and
+ * debuggability extensions (Patches 1..6).
+ */
+
+#include <kunit/test.h>
+#include <kunit/visibility.h>
+#include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/errno.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/module.h>
+#include <linux/nmi.h>
+#include <linux/perf_event.h>
+#include <linux/types.h>
+#include <linux/watchdog.h>
+#ifdef CONFIG_ARM64
+#include <asm/paravirt.h>
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+#include <linux/perf/arm_pmuv3.h>
+#endif
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+/* Patch 1: Normal hrtimer progress resets consecutive touch counter */
+static void p1_touch_budget_normal_advance_test(struct kunit *test)
+{
+	unsigned int consec = 2;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(true, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+}
+
+/* Patch 1: Consecutive touches saturate at budget and support runtime increase */
+static void p1_touch_budget_exhaustion_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 1U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 2U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+
+	/* Raising budget at runtime from 3 to 4 grants one more exemption */
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 4, false));
+	KUNIT_EXPECT_EQ(test, consec, 4U);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_touch_budget_allow(false, &consec, 4, false));
+}
+
+/* Patch 1: Budget == 0 preserves legacy unlimited touch exemptions */
+static void p1_touch_budget_zero_unlimited_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+	int i;
+
+	for (i = 0; i < 10; i++)
+		KUNIT_EXPECT_TRUE(test,
+				  watchdog_touch_budget_allow(false, &consec,
+							      0, false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+}
+
+/* Patch 1: Active KGDB debugger session stays exempt past budget */
+static void p1_touch_budget_debugger_exempt_test(struct kunit *test)
+{
+	unsigned int consec = 5;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 2, true));
+	KUNIT_EXPECT_EQ(test, consec, 5U);
+}
+#endif /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT)
+/* Patch 2: Steal-time pause threshold (2/5 * watchdog_thresh) & 1s floor */
+static void p2_arm64_pv_steal_thresh_calc_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(0), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(1), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(2), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(10),
+			4ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(20),
+			8ULL * NSEC_PER_SEC);
+}
+
+/* Patch 2: Split-burst steal accumulation, 1s+4s freeze, overcommit & rollback */
+static void p2_arm64_pv_steal_pause_detection_test(struct kunit *test)
+{
+	u64 last_steal = 0, last_mono = 0, accum = 0;
+	bool inited = false;
+	u64 thresh = 4ULL * NSEC_PER_SEC;
+	int i;
+
+	/* First sample initializes baseline without false positive */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(20ULL * NSEC_PER_SEC,
+						      100ULL * NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test, inited);
+	KUNIT_EXPECT_EQ(test, last_steal, 20ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Steady 5% trickle steal stays below burst gate */
+	for (i = 1; i <= 30; i++) {
+		u64 s = (20ULL * NSEC_PER_SEC) + (u64)i * 200000000ULL;
+		u64 m = (100ULL * NSEC_PER_SEC) + (u64)i * 4ULL * NSEC_PER_SEC;
+
+		KUNIT_EXPECT_FALSE(test,
+				   arm64_pv_steal_check_pause(s, m, &last_steal,
+							      &last_mono,
+							      &accum, &inited,
+							      thresh));
+	}
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Sustained 50% overcommit must not accumulate into a false pause */
+	for (i = 1; i <= 5; i++) {
+		u64 s = last_steal + 2ULL * NSEC_PER_SEC;
+		u64 m = last_mono + 4ULL * NSEC_PER_SEC;
+
+		KUNIT_EXPECT_FALSE(test,
+				   arm64_pv_steal_check_pause(s, m, &last_steal,
+							      &last_mono,
+							      &accum, &inited,
+							      thresh));
+	}
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* 1s normal execution followed by a 4s host freeze triggers */
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 4ULL * NSEC_PER_SEC,
+						     last_mono + 5ULL * NSEC_PER_SEC,
+						     &last_steal, &last_mono,
+						     &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Split host pause across two callers (2.2s + 2.2s >= 4.0s) triggers */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						      last_mono + 2210000000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						     last_mono + 2210000000ULL,
+						     &last_steal, &last_mono,
+						     &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Back-to-back caller in same tick observes zero remaining delta */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal, last_mono + 1000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+
+	/* Live-migration steal counter rollback resets baseline cleanly */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(1ULL * NSEC_PER_SEC,
+						      last_mono + NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, last_steal, 1ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+}
+#endif
+
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+struct mock_wdt_ctx {
+	int stop_calls;
+	int ret_code;
+};
+
+static int mock_wdt_start(struct watchdog_device *wdd)
+{
+	return 0;
+}
+
+static int mock_wdt_stop(struct watchdog_device *wdd)
+{
+	struct mock_wdt_ctx *ctx = watchdog_get_drvdata(wdd);
+
+	ctx->stop_calls++;
+	return ctx->ret_code;
+}
+
+static const struct watchdog_ops mock_wdt_ops = {
+	.owner = THIS_MODULE,
+	.start = mock_wdt_start,
+	.stop = mock_wdt_stop,
+};
+
+/* Patch 3: WDOG_STOP_ON_PANIC bit & module-parameter override policy */
+static void p3_watchdog_stop_on_panic_policy_test(struct kunit *test)
+{
+	struct watchdog_device wdd = { };
+
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+	watchdog_stop_on_panic(&wdd);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* -1 preserves driver opt-in */
+	watchdog_apply_stop_on_panic_policy(&wdd, -1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 0 forces policy off */
+	watchdog_apply_stop_on_panic_policy(&wdd, 0);
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 1 forces policy on for atomic-safe drivers */
+	watchdog_apply_stop_on_panic_policy(&wdd, 1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 1 must not enable non-atomic drivers */
+	clear_bit(WDOG_STOP_ON_PANIC, &wdd.status);
+	clear_bit(WDOG_ATOMIC_PANIC_STOP, &wdd.status);
+	watchdog_apply_stop_on_panic_policy(&wdd, 1);
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+}
+
+/* Patch 3: Atomic panic stop handler clears both RUNNING and ACTIVE on success */
+static void p3_watchdog_panic_handler_mock_test(struct kunit *test)
+{
+	struct mock_wdt_ctx ctx = { .stop_calls = 0, .ret_code = 0 };
+	struct watchdog_device wdd = { .ops = &mock_wdt_ops };
+
+	watchdog_set_drvdata(&wdd, &ctx);
+
+	/* Inactive hardware watchdog is not stopped */
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 0);
+
+	/* Running hardware watchdog is stopped and bits cleared; nested panic is a no-op */
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	set_bit(WDOG_ACTIVE, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 1);
+	KUNIT_EXPECT_FALSE(test, watchdog_hw_running(&wdd));
+	KUNIT_EXPECT_FALSE(test, watchdog_active(&wdd));
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 1);
+
+	/* Failed stop preserves WDOG_HW_RUNNING bit */
+	ctx.ret_code = -EIO;
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), -EIO);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 2);
+	KUNIT_EXPECT_TRUE(test, watchdog_hw_running(&wdd));
+
+	/* Active window during watchdog_stop() still triggers panic stop */
+	ctx.ret_code = 0;
+	clear_bit(WDOG_HW_RUNNING, &wdd.status);
+	set_bit(WDOG_ACTIVE, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 3);
+	KUNIT_EXPECT_FALSE(test, watchdog_active(&wdd));
+}
+#endif /* CONFIG_WATCHDOG_CORE */
+
+#ifdef CONFIG_SMP
+/* Patch 4: CPU hotplug AP stall state selector & step name lookup */
+static void p4_cpuhp_ap_stall_state_and_name_test(struct kunit *test)
+{
+	const char *name;
+
+	/* Active callback overrides post-decremented teardown st->state */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_AP_ONLINE_DYN,
+					     CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN - 1),
+			CPUHP_AP_ONLINE_DYN);
+
+	/* Idle multi-step fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_TEARDOWN_CPU);
+
+	/* Single-callback mode fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(true, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_AP_ONLINE_DYN);
+
+	name = cpuhp_ap_stall_step_name(CPUHP_TEARDOWN_CPU);
+	KUNIT_ASSERT_NOT_NULL(test, name);
+	KUNIT_EXPECT_NE(test, strcmp(name, "unnamed"), 0);
+
+	/* Out-of-bounds state safely falls back to "unnamed" */
+	KUNIT_EXPECT_STREQ(test,
+			   cpuhp_ap_stall_step_name((enum cpuhp_state)9999),
+			   "unnamed");
+}
+#endif /* CONFIG_SMP */
+
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+static void dummy_non_wdog_overflow(struct perf_event *event,
+				    struct perf_sample_data *data,
+				    struct pt_regs *regs)
+{
+}
+
+/* Patch 5: arm_pmuv3 watchdog cycle counter predicate rejects non-watchdog events */
+static void p5_arm_pmuv3_watchdog_event_filter_test(struct kunit *test)
+{
+	struct perf_event *ev;
+
+	ev = kunit_kzalloc(test, sizeof(*ev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ev);
+
+	/* Arbitrary pinned kernel CPU_CYCLES event (e.g. rcutorture) -> false */
+	ev->attach_state = 0;
+	ev->attr.pinned = 1;
+	ev->overflow_handler = dummy_non_wdog_overflow;
+	ev->attr.type = PERF_TYPE_HARDWARE;
+	ev->attr.config = PERF_COUNT_HW_CPU_CYCLES;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+
+	/* Task-attached userspace pinned cycle event -> false */
+	ev->attach_state = PERF_ATTACH_TASK;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+
+	/* NULL overflow handler -> false */
+	ev->attach_state = 0;
+	ev->overflow_handler = NULL;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+}
+#endif /* CONFIG_ARM_PMUV3 */
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+/* Patch 6: nohz_full heartbeat FSM & live per-CPU register/kick/unregister */
+static void p6_s4_nohz_heartbeat_stall_and_api_test(struct kunit *test)
+{
+	unsigned long saved = 10;
+	unsigned long last_j = 1000;
+	unsigned long thresh = 5 * HZ;
+	bool warned = false;
+	unsigned int cpu, kcpu;
+	unsigned long b0, b1;
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 2 * HZ,
+						      thresh));
+	KUNIT_EXPECT_EQ(test, saved, 11UL);
+	KUNIT_EXPECT_EQ(test, last_j, 1000UL + 2 * HZ);
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 6 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						     &warned, 1000 + 7 * HZ,
+						     thresh));
+	KUNIT_EXPECT_TRUE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 8 * HZ,
+						      thresh));
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(12, &saved, &last_j,
+						      &warned, 1000 + 9 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	/* Out-of-range CPU safety check */
+	watchdog_nohz_heartbeat_register(nr_cpu_ids + 4);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_heartbeat_is_registered(nr_cpu_ids));
+
+	/* Do not clobber an active live nohz heartbeat monitor */
+	cpu = raw_smp_processor_id();
+	if (watchdog_nohz_heartbeat_is_registered(cpu))
+		kunit_skip(test, "CPU%u already has a live heartbeat monitor",
+			   cpu);
+
+	watchdog_nohz_heartbeat_register(cpu);
+	KUNIT_EXPECT_TRUE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+
+	/* Capture beats inside get_cpu()/put_cpu(), assert outside atomic ctx */
+	kcpu = get_cpu();
+	b0 = watchdog_nohz_heartbeat_read_beats(kcpu);
+	watchdog_nohz_heartbeat_kick();
+	b1 = watchdog_nohz_heartbeat_read_beats(kcpu);
+	put_cpu();
+	KUNIT_EXPECT_EQ(test, b1, b0 + 1);
+
+	watchdog_nohz_heartbeat_unregister(cpu);
+	KUNIT_EXPECT_FALSE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+}
+#endif /* CONFIG_LOCKUP_DETECTOR */
+
+static struct kunit_case watchdog_kunit_cases[] = {
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	KUNIT_CASE(p1_touch_budget_normal_advance_test),
+	KUNIT_CASE(p1_touch_budget_exhaustion_test),
+	KUNIT_CASE(p1_touch_budget_zero_unlimited_test),
+	KUNIT_CASE(p1_touch_budget_debugger_exempt_test),
+#endif
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT)
+	KUNIT_CASE(p2_arm64_pv_steal_thresh_calc_test),
+	KUNIT_CASE(p2_arm64_pv_steal_pause_detection_test),
+#endif
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+	KUNIT_CASE(p3_watchdog_stop_on_panic_policy_test),
+	KUNIT_CASE(p3_watchdog_panic_handler_mock_test),
+#endif
+#ifdef CONFIG_SMP
+	KUNIT_CASE(p4_cpuhp_ap_stall_state_and_name_test),
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+	KUNIT_CASE(p5_arm_pmuv3_watchdog_event_filter_test),
+#endif
+#ifdef CONFIG_LOCKUP_DETECTOR
+	KUNIT_CASE(p6_s4_nohz_heartbeat_stall_and_api_test),
+#endif
+	{}
+};
+
+static struct kunit_suite watchdog_kunit_suite = {
+	.name = "watchdog-hardlockup-debug",
+	.test_cases = watchdog_kunit_cases,
+};
+
+kunit_test_suite(watchdog_kunit_suite);
+
+MODULE_DESCRIPTION("KUnit tests for hardlockup debuggability extensions");
+MODULE_LICENSE("GPL");
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index ad803ac4bd3a..ba7ac7b6e86f 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2860,6 +2860,21 @@ config SYSCTL_KUNIT_TEST
 
 	  If unsure, say N.
 
+config WATCHDOG_KUNIT_TEST
+	tristate "KUnit test for hardlockup watchdog debuggability extensions" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	depends on LOCKUP_DETECTOR || WATCHDOG_CORE || SMP || ARM_PMUV3 || (ARM64 && PARAVIRT)
+	depends on WATCHDOG_CORE || !WATCHDOG_CORE
+	default KUNIT_ALL_TESTS
+	help
+	  This builds the per-patch KUnit unit and white-box test suite
+	  covering hardlockup touch budget limits, arm64 PV_TIME_ST guest
+	  pause detection, WDOG_STOP_ON_PANIC policy, CPU hotplug AP stall
+	  diagnostics, arm_pmuv3 cycle counter reservation, and cross-CPU
+	  idle / nohz_full heartbeat monitoring.
+
+	  If unsure, say N.
+
 config ERRSEQ_KUNIT_TEST
 	tristate "KUnit test for errseq" if !KUNIT_ALL_TESTS
 	depends on KUNIT
-- 
2.32.0

