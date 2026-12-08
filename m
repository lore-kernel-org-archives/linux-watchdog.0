Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734242;
	b=y9XJah+Lm3hd4Eh9mantpehmJwSUHcQIAFT/TCUk03nOVSqlIThgm/+DibCGEvdBleF/
	 QqbC7iQBstpaBeAEIDcoirN8y8iywL4c1I7sl0Guex9OC58coKdQ3xw0UQ4+Zea9bu20g
	 +bTIrofozj9wJFi2lLi3/6FiHzJ+DprPPPiaC2A83jP1hV6o3+Bcb4ao06lpgV0usf4Rf
	 lPoNwV8VMXKL9GsN8gyRCwgcWvem7ScoGEZA6oQtIFNEQUy4HMk/rQW1rhCAj50+piIPs
	 kEvJVzTuS0+M7lvgd9zbqY8PX4syYbO14vzq/5X0gWuntq4xN3WHPsQrA+qGIHeF56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yrQ135eT/c8XOR0acVY2DNCT+5y5sneb/lM771lKsVc=;
	b=C8NMDThWbMnSGmAVNJJ5uMneBZjUj1qX8omnM/mLxl5qDs1q9ZIuR1XgOaxUX7fuMz6T
	 VAt3QwTCfxO31f+kWaWKbu1YpmAkAbJ8EBdVCWX4Bpf8rxFHoQF56jHfI2SPKIThlU3AY
	 jgzjM9mNIfLd68a6vum148VE1BihcBlXfYRXcSrmX4w3Cb0xdvWeyW2Qjp24lQhgJpsND
	 ciJevyqbm/ctcH0M4ZpT4SDnI4w7Yyn+yImTQ4nxpyY3c5FtZhZobQF7IlK55ZauqnsRJ
	 tvNSwNzBN4hlNIylXzsz8CbuRqDYhKAeUgnSerEVluel78CpMRmtPMNojOoykrd9SsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+wH4rgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D42606A31D;
	Tue,  8 Dec 2026 12:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+wH4rgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AACD1F00A10;
	Tue,  8 Dec 2026 12:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734242;
	bh=yrQ135eT/c8XOR0acVY2DNCT+5y5sneb/lM771lKsVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X+wH4rgyhQhYIVkpGedU+AYBJMwrbtVup37RzUI5au6ROMmA7wKT64dISi7fpSg2f
	 qM3WrDH4Pcw7kswJ7Z7sIbJNi4kpozGcycv1+YmBcDaenGjx2biq3mkXytZUyIQpwj
	 OBhU7l4PtbSx0BFtdAhUJsh1nC2RiCI67/cL0rKG0eaPkyB0+2NVwlGNEYqRiU3mO4
	 CytSXBky6orVjmwVXKtVbBe4SneBaoVpH46y5vmog6d3wepoyI7gAY19pHOd4mfD+H
	 ZUVtB3MjlxBjf2A1yk7q19IEAfMHsTpgP5Ypm9Hv7AcqxPzWb68YsBcJi0+S32zbsr
	 lZjcIjqFMDjBw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock
Date: Tue,  8 Dec 2026 12:49:57 +0000
Message-ID: <20261208125014.4059679-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208125014.4059679-1-lee@kernel.org>
References: <20261208125014.4059679-1-lee@kernel.org>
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

octeon_wdt_poke_irq() runs in hardirq context (IRQF_NO_THREAD) and
updates per_cpu_countdown[], disables the watchdog IRQ, and clears
irq_enabled_cpus without locking.  Concurrently, octeon_wdt_ping()
writes per_cpu_countdown[] and tests irq_enabled_cpus in process
context.  This allows octeon_wdt_ping() to miss the cleared bit and
leave the watchdog IRQ permanently disabled, or lose a countdown reset.

Protect per-CPU countdown and IRQ-enable state with a per-CPU
raw_spinlock_t across the IRQ handler, ping, and CPU hotplug callbacks
so hardirq handlers on different CPUs never contend with one another,
use READ_ONCE()/WRITE_ONCE() for do_countdown and countdown_reset,
defer enable_irq() and panic() until after the lock is released, and
guard online-CPU iterations with cpus_read_lock().

Fixes: 4c076fb41ac9 ("WATCHDOG: Add watchdog driver for OCTEON SOCs")
Closes: https://sashiko.dev/#/bug/linux-1d98fa88-4055-42e9-b51b-69f0073793a8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Switch from a global lock to a per-CPU raw_spinlock_t to avoid cross-CPU hardirq contention
 - Defer enable_irq() and panic() until after releasing the raw spinlock
 - Use READ_ONCE()/WRITE_ONCE() for do_countdown and countdown_reset, and guard online-CPU loops with cpus_read_lock()

 drivers/watchdog/octeon-wdt-main.c | 66 +++++++++++++++++++++++-------
 1 file changed, 52 insertions(+), 14 deletions(-)

diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
index d29a63899847..c204a18e1726 100644
--- a/drivers/watchdog/octeon-wdt-main.c
+++ b/drivers/watchdog/octeon-wdt-main.c
@@ -55,6 +55,8 @@
 #include <linux/cpu.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
+#include <linux/percpu.h>
+#include <linux/spinlock.h>
 #include <linux/stringify.h>
 
 #include <asm/mipsregs.h>
@@ -85,6 +87,7 @@ static unsigned int countdown_reset;
 static unsigned int per_cpu_countdown[NR_CPUS];
 
 static cpumask_t irq_enabled_cpus;
+static DEFINE_PER_CPU(raw_spinlock_t, octeon_wdt_lock);
 
 #define WD_TIMO 60			/* Default heartbeat = 60 seconds */
 
@@ -138,8 +141,12 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 	int cpu = raw_smp_processor_id();
 	unsigned int core = cpu2core(cpu);
 	int node = cpu_to_node(cpu);
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
+	bool should_panic = false;
 
-	if (do_countdown) {
+	raw_spin_lock_irqsave(lock, flags);
+	if (READ_ONCE(do_countdown)) {
 		if (per_cpu_countdown[cpu] > 0) {
 			/* We're alive, poke the watchdog */
 			cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
@@ -148,13 +155,17 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 			/* Bad news, you are about to reboot. */
 			disable_irq_nosync(cpl);
 			cpumask_clear_cpu(cpu, &irq_enabled_cpus);
-			if (panic_on_timeout)
-				panic("Watchdog timeout");
+			should_panic = panic_on_timeout;
 		}
 	} else {
 		/* Not open, just ping away... */
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 	}
+	raw_spin_unlock_irqrestore(lock, flags);
+
+	if (should_panic)
+		panic("Watchdog timeout");
+
 	return IRQ_HANDLED;
 }
 
@@ -335,6 +346,8 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	unsigned int core;
 	int node;
 	union cvmx_ciu_wdogx ciu_wdog;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 
@@ -348,6 +361,11 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
 	free_irq(octeon_wdt_cpu_to_irq(cpu), octeon_wdt_poke_irq);
+
+	raw_spin_lock_irqsave(lock, flags);
+	cpumask_clear_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
+
 	return 0;
 }
 
@@ -359,6 +377,8 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	int node;
 	struct irq_domain *domain;
 	int hwirq;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 	node = cpu_to_node(cpu);
@@ -369,7 +389,10 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	ciu_wdog.u64 = 0;
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
-	per_cpu_countdown[cpu] = countdown_reset;
+	raw_spin_lock_irqsave(lock, flags);
+	per_cpu_countdown[cpu] = READ_ONCE(countdown_reset);
+	cpumask_set_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
 
 	if (octeon_has_feature(OCTEON_FEATURE_CIU3)) {
 		/* Must get the domain for the watchdog block */
@@ -392,8 +415,6 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 		irq_set_affinity(irq, cpumask_of(cpu));
 	}
 
-	cpumask_set_cpu(cpu, &irq_enabled_cpus);
-
 	/* Poke the watchdog to clear out its state */
 	cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 
@@ -415,18 +436,30 @@ static int octeon_wdt_ping(struct watchdog_device __always_unused *wdog)
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
+		raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+		unsigned int reset = READ_ONCE(countdown_reset);
+		unsigned long flags;
+		bool reenable = false;
+
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
-		per_cpu_countdown[cpu] = countdown_reset;
-		if ((countdown_reset || !do_countdown) &&
+
+		raw_spin_lock_irqsave(lock, flags);
+		per_cpu_countdown[cpu] = reset;
+		if ((reset || !READ_ONCE(do_countdown)) &&
 		    !cpumask_test_cpu(cpu, &irq_enabled_cpus)) {
-			/* We have to enable the irq */
-			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 			cpumask_set_cpu(cpu, &irq_enabled_cpus);
+			reenable = true;
 		}
+		raw_spin_unlock_irqrestore(lock, flags);
+
+		if (reenable)
+			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 	}
+	cpus_read_unlock();
 	return 0;
 }
 
@@ -451,7 +484,7 @@ static void octeon_wdt_calc_parameters(int t)
 	 * then to the nmi, so we subtract them off.
 	 */
 
-	countdown_reset = periods > 2 ? periods - 2 : 0;
+	WRITE_ONCE(countdown_reset, periods > 2 ? periods - 2 : 0);
 	heartbeat = t;
 	timeout_cnt = ((octeon_get_io_clock_rate() / divisor) * timeout_sec) >> 8;
 }
@@ -472,6 +505,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
@@ -482,6 +516,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 		cvmx_write_csr_node(node, CVMX_CIU_WDOGX(coreid), ciu_wdog.u64);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
 	}
+	cpus_read_unlock();
 	octeon_wdt_ping(wdog); /* Get the irqs back on. */
 	return 0;
 }
@@ -489,13 +524,13 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 static int octeon_wdt_start(struct watchdog_device *wdog)
 {
 	octeon_wdt_ping(wdog);
-	do_countdown = 1;
+	WRITE_ONCE(do_countdown, 1);
 	return 0;
 }
 
 static int octeon_wdt_stop(struct watchdog_device *wdog)
 {
-	do_countdown = 0;
+	WRITE_ONCE(do_countdown, 0);
 	octeon_wdt_ping(wdog);
 	return 0;
 }
@@ -526,7 +561,10 @@ static enum cpuhp_state octeon_wdt_online;
  */
 static int __init octeon_wdt_init(void)
 {
-	int ret;
+	int cpu, ret;
+
+	for_each_possible_cpu(cpu)
+		raw_spin_lock_init(per_cpu_ptr(&octeon_wdt_lock, cpu));
 
 	octeon_wdt_bootvector = cvmx_boot_vector_get();
 	if (!octeon_wdt_bootvector) {
-- 
2.56.1.987.g2ec0ab4260-goog

