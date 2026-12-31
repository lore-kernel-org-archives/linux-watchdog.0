Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705391;
	b=E3Y7I8JHB/4Lipr4H5nTUbPKbyCMTm2h9yM/bBL8s1piJCcxv/hTVZ6hmDhpasqAAOD7
	 FMR7lxTiM4VxQNsBXbo8wIU4v9eZ9LRQJ5g0Kb9XMoe1+MLcVwhwzUdORFCiXKipMW+Ep
	 r/au8qtzfuo1THpFygj2HrR5dIVGZN+pSAS4UJUd0OvjAjBetrJKTbSEfx7h/TVlcjhvY
	 DB/LefQg8QYHh46zNKT4ZTonhr9K/yqKY+JEpP4UbjjsVRoUcxLUtAUgv2LTQita5gkyU
	 aTslFXC95qXlnyYuEXJCmhalklTvqtwdtRtUubDJZYJCmsyUcC6hrVWDdgQwMRCbHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705391;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/amuXJdzvPaRWY5MLJeXHd1QdXKsHnCJFY+16uSEgmg=;
	b=a7bhOPQRS5Mb1yxrRAaszYdglcj+mfn5RxNmQNL1L76kiOUGenyd0eY7cDYtl8JAMU3Z
	 vL3cRXvyWO8pCwDr/KIZ6f7a+RkOsHPU789rrDsREhatV7TH3WTIATLtSVLBZ3yS1Wvfw
	 jj5Q4UFiDyObHODLmEeX3vKn3ehxFkKyeqRF9QjmJtQA2k/pZZ3eAInJcyK1VgSAOrV2K
	 hcIMsG/YMRn3uvPY9esEDe9T0cyPlRQ0r0rpGAY5MxsyzF7HHfkLxsOhF9DPRoqGKoMyR
	 1Xj2P2Xx+HVhKWQNDYo8Piham6noRl7AzteszaPT9F9jP8bYAN/LUpx2OzkunuFuUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=ZQeZNnaV;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6AE60A2612;
	Thu, 31 Dec 2026 08:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6AE60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=ZQeZNnaV
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 45CF76000098;
	Thu, 31 Dec 2026 09:23:09 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73aRs7GPP_Yg; Thu, 31 Dec 2026 09:23:04 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id CC2FE600008D;
	Thu, 31 Dec 2026 09:23:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com CC2FE600008D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798705384;
	bh=/amuXJdzvPaRWY5MLJeXHd1QdXKsHnCJFY+16uSEgmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZQeZNnaVy5hSj+jXJKifky/AycRFwMH+fyWx/00ZQ5YCFz9pE7+ZI/csYS4oa7+9R
	 bqYiKoNqpTZWMBh3YjEz3+CzgX5ccjKD0i5Rrsutmy/cVtVCuKr51ujm2beDsxSlIN
	 BaA1+BeDvuv3BL4YFIaPqN4EMraUibRjdBmv3Ahbdq18HhzKvIIcdztaPP999dKH+4
	 3lq57u3ypzwjJv066kfQ1ZCuPEV+REezIfmWqxwM98h72OxxwJo9MRxzgVFIoG63eb
	 JzhMC47NDxMgso+LHqGorKIhjBE/LWI2fbnGXWAQoPNPjIIDfEaO496USLVBX8aAQb
	 0CUrt1MXAyAgQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 996C418000B7;
	Thu, 31 Dec 2026 16:23:00 +0800 (+08)
From: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	alexandre.belloni@bootlin.com,
	krzk+dt@kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	linux@roeck-us.net,
	wim@linux-watchdog.org
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	lakshay.piplani@nxp.com,
	Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Subject: [PATCH v10 3/4] rtc: pcf8525: Add watchdog support
Date: Thu, 31 Dec 2026 13:52:46 +0530
Message-Id: <20261231082247.1969688-4-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
References: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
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

Extend the PCF8525 driver with an optional alarm-only watchdog.

The watchdog output is INTB, which shares its pin with CLKOUT. The
watchdog is registered only when INTB is described and CONFIG_WATCHDOG
is enabled. It cannot reset the system, so it uses WDIOF_ALARMONLY.

The counter uses the 1/4 Hz clock, giving a timeout of 4 to 1016
seconds in steps of 4 seconds.

Across suspend the INTB interrupt is disabled and the output is masked,
but the counter keeps running.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
---
 drivers/rtc/Kconfig       |   4 +-
 drivers/rtc/rtc-pcf8525.c | 446 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 449 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 848bcde41f2a..68b17ad29ed4 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -526,11 +526,13 @@ config RTC_DRV_PCF8523
 config RTC_DRV_PCF8525
 	tristate "NXP PCF8525"
 	select REGMAP_I2C
+	select WATCHDOG_CORE if WATCHDOG
 	help
 	  If you say yes here you get support for the NXP PCF8525 RTC chip.
 	  The PCF8525 is an I2C real-time clock with alarm, external timestamp
 	  capture and recording of the last calendar write, crystal aging offset
-	  correction, and backup power switchover.
+	  correction, backup power switchover, and an integrated watchdog
+	  timer.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called rtc-pcf8525.
diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
index 1123a13f40ff..04f1df44f18e 100644
--- a/drivers/rtc/rtc-pcf8525.c
+++ b/drivers/rtc/rtc-pcf8525.c
@@ -16,8 +16,10 @@
 #include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/pm.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/pm_wakeup.h>
 #include <linux/property.h>
@@ -26,6 +28,7 @@
 #include <linux/sysfs.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/watchdog.h>
 
 #define PCF8525_REG_CTRL1		0x00
 #define PCF8525_REG_CTRL2		0x01
@@ -49,7 +52,11 @@
 
 #define PCF8525_REG_INTA_MASK1		0x28
 #define PCF8525_REG_INTA_MASK2		0x29
+#define PCF8525_REG_INTB_MASK1		0x2A
+#define PCF8525_REG_INTB_MASK2		0x2B
 
+#define PCF8525_REG_WD_CTL		0x2C
+#define PCF8525_REG_WD_VAL		0x2D
 #define PCF8525_REG_TEMP		0x2E
 
 #define PCF8525_CTRL1_STOP		BIT(5)
@@ -76,6 +83,7 @@
 #define PCF8525_CTRL5_XTL_TYP		BIT(0)
 
 #define PCF8525_CLKOUT_OTPR		BIT(4)
+#define PCF8525_CLKOUT_CLKOE		BIT(3)
 
 #define PCF8525_TS_CTL1_TSM		BIT(7)
 #define PCF8525_TS_CTL1_TSOFF		BIT(6)
@@ -90,10 +98,21 @@
 #define PCF8525_RESET_CPR_CMD		0xA4
 
 /* A set bit in the INTx_MASKy registers masks the interrupt source. */
+#define PCF8525_MASK1_WD_CD		BIT(0)
 #define PCF8525_MASK1_AIE		BIT(2)
 #define PCF8525_MASK1_ALL		GENMASK(5, 0)
 #define PCF8525_MASK2_TSIE		BIT(3)
 
+#define PCF8525_WD_CTL_WD_CD		BIT(7)
+#define PCF8525_WD_CTL_TF_MASK		GENMASK(1, 0)
+#define PCF8525_WD_TF_QUARTER_HZ	2
+
+#define PCF8525_WD_VAL_STOP		0
+#define PCF8525_WD_VAL_MIN		2
+#define PCF8525_WD_VAL_MAX		255
+#define PCF8525_WD_TICK_S		4
+#define PCF8525_WD_DEFAULT_TIMEOUT_S	60
+
 #define PCF8525_AGING_STEP_NUM		298L
 #define PCF8525_AGING_STEP_DEN		10L
 
@@ -104,6 +123,7 @@
 
 struct pcf8525 {
 	struct rtc_device *rtc;
+	struct watchdog_device wdd;
 	struct regmap *regmap;
 	struct mutex io_lock;	/* serializes chip I/O and the TS1 cache */
 	time64_t ts;
@@ -113,6 +133,9 @@ struct pcf8525 {
 	bool otp_pending;
 	bool calendar_uncertain;
 	int irq_inta;
+	int irq_intb;
+	bool wdt_rearm_pending;
+	bool clkout_enabled;
 };
 
 static const struct regmap_config pcf8525_regmap_cfg = {
@@ -817,6 +840,345 @@ static const struct rtc_class_ops pcf8525_rtc_ops = {
 	.param_set = pcf8525_param_set,
 };
 
+/* WDTF is set when the counter reaches 1, so a value n gives n - 1 ticks. */
+static unsigned int pcf8525_wdt_timeout_to_val(unsigned int timeout)
+{
+	return clamp_val(DIV_ROUND_UP(timeout, PCF8525_WD_TICK_S) + 1,
+			 PCF8525_WD_VAL_MIN, PCF8525_WD_VAL_MAX);
+}
+
+static unsigned int pcf8525_wdt_val_to_timeout(unsigned int val)
+{
+	return (val - 1) * PCF8525_WD_TICK_S;
+}
+
+static int pcf8525_wdt_reload(struct watchdog_device *wdd)
+{
+	struct pcf8525 *pcf8525 = watchdog_get_drvdata(wdd);
+
+	lockdep_assert_held(&pcf8525->io_lock);
+
+	return regmap_write(pcf8525->regmap, PCF8525_REG_WD_VAL,
+			    pcf8525_wdt_timeout_to_val(wdd->timeout));
+}
+
+/* Load the counter with INTB masked; enable WD_CD and the route last. */
+static int pcf8525_wdt_arm(struct watchdog_device *wdd)
+{
+	struct pcf8525 *pcf8525 = watchdog_get_drvdata(wdd);
+	struct regmap *regmap = pcf8525->regmap;
+	int ret;
+
+	lockdep_assert_held(&pcf8525->io_lock);
+
+	ret = regmap_set_bits(regmap, PCF8525_REG_INTB_MASK1,
+			      PCF8525_MASK1_WD_CD);
+	if (ret)
+		goto rollback_start;
+
+	ret = regmap_clear_bits(regmap, PCF8525_REG_WD_CTL,
+				PCF8525_WD_CTL_WD_CD);
+	if (ret)
+		goto rollback_start;
+
+	ret = pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_WDTF, 0);
+	if (ret)
+		goto rollback_start;
+
+	ret = pcf8525_wdt_reload(wdd);
+	if (ret)
+		goto rollback_start;
+
+	ret = regmap_set_bits(regmap, PCF8525_REG_WD_CTL,
+			      PCF8525_WD_CTL_WD_CD);
+	if (ret)
+		goto rollback_start;
+
+	ret = regmap_clear_bits(regmap, PCF8525_REG_INTB_MASK1,
+				PCF8525_MASK1_WD_CD);
+	if (!ret)
+		return 0;
+
+rollback_start:
+	regmap_set_bits(regmap, PCF8525_REG_INTB_MASK1, PCF8525_MASK1_WD_CD);
+	regmap_clear_bits(regmap, PCF8525_REG_WD_CTL, PCF8525_WD_CTL_WD_CD);
+	regmap_write(regmap, PCF8525_REG_WD_VAL, PCF8525_WD_VAL_STOP);
+
+	return ret;
+}
+
+static int pcf8525_wdt_start(struct watchdog_device *wdd)
+{
+	struct pcf8525 *pcf8525 = watchdog_get_drvdata(wdd);
+	int ret;
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	ret = pcf8525_wdt_arm(wdd);
+	if (!ret)
+		pcf8525->wdt_rearm_pending = false;
+
+	return ret;
+}
+
+static int pcf8525_wdt_restore(struct pcf8525 *pcf8525)
+{
+	struct regmap *regmap = pcf8525->regmap;
+	int ret;
+
+	lockdep_assert_held(&pcf8525->io_lock);
+
+	pcf8525->wdt_rearm_pending = true;
+
+	ret = regmap_set_bits(regmap, PCF8525_REG_INTB_MASK1,
+			      PCF8525_MASK1_WD_CD);
+	if (ret)
+		return ret;
+
+	ret = regmap_set_bits(regmap, PCF8525_REG_WD_CTL,
+			      PCF8525_WD_CTL_WD_CD);
+	if (ret)
+		return ret;
+
+	/* Reload before clearing any expiry latched during suspend. */
+	ret = pcf8525_wdt_reload(&pcf8525->wdd);
+	if (ret)
+		return ret;
+
+	ret = pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_WDTF, 0);
+	if (ret)
+		return ret;
+
+	ret = regmap_clear_bits(regmap, PCF8525_REG_INTB_MASK1,
+				PCF8525_MASK1_WD_CD);
+	if (ret) {
+		if (regmap_set_bits(regmap, PCF8525_REG_INTB_MASK1,
+				    PCF8525_MASK1_WD_CD))
+			dev_warn_ratelimited(pcf8525->wdd.parent,
+					     "failed to re-mask INTB\n");
+		return ret;
+	}
+
+	pcf8525->wdt_rearm_pending = false;
+
+	return 0;
+}
+
+static int pcf8525_wdt_ping(struct watchdog_device *wdd)
+{
+	struct pcf8525 *pcf8525 = watchdog_get_drvdata(wdd);
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	if (pcf8525->wdt_rearm_pending)
+		return pcf8525_wdt_restore(pcf8525);
+
+	return pcf8525_wdt_reload(wdd);
+}
+
+static int pcf8525_wdt_stop(struct watchdog_device *wdd)
+{
+	struct pcf8525 *pcf8525 = watchdog_get_drvdata(wdd);
+	int ret;
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	/* Loading 0 clears WDTF/nINTB and stops the hardware counter. */
+	ret = regmap_write(pcf8525->regmap, PCF8525_REG_WD_VAL,
+			   PCF8525_WD_VAL_STOP);
+	if (!ret)
+		pcf8525->wdt_rearm_pending = false;
+
+	return ret;
+}
+
+static int pcf8525_wdt_set_timeout(struct watchdog_device *wdd,
+				   unsigned int timeout)
+{
+	struct pcf8525 *pcf8525 = watchdog_get_drvdata(wdd);
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	wdd->timeout = pcf8525_wdt_val_to_timeout(pcf8525_wdt_timeout_to_val(timeout));
+
+	/* watchdog core reloads an active watchdog after .set_timeout(). */
+	return 0;
+}
+
+static const struct watchdog_info pcf8525_wdt_info = {
+	.identity = "NXP PCF8525 Watchdog",
+	.options = WDIOF_KEEPALIVEPING | WDIOF_SETTIMEOUT |
+		   WDIOF_MAGICCLOSE | WDIOF_ALARMONLY,
+};
+
+static const struct watchdog_ops pcf8525_wdt_ops = {
+	.owner = THIS_MODULE,
+	.start = pcf8525_wdt_start,
+	.stop = pcf8525_wdt_stop,
+	.ping = pcf8525_wdt_ping,
+	.set_timeout = pcf8525_wdt_set_timeout,
+};
+
+static irqreturn_t pcf8525_wdt_irq(int irq, void *data)
+{
+	struct device *dev = data;
+	struct pcf8525 *pcf8525 = dev_get_drvdata(dev);
+	unsigned int ctrl2;
+	int ret;
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	ret = regmap_read(pcf8525->regmap, PCF8525_REG_CTRL2, &ctrl2);
+	if (ret) {
+		dev_warn_ratelimited(dev, "failed to read watchdog status: %d\n", ret);
+		return IRQ_NONE;
+	}
+
+	if (!(ctrl2 & PCF8525_CTRL2_WDTF))
+		return IRQ_NONE;
+
+	ret = pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_WDTF, 0);
+	if (ret) {
+		dev_warn_ratelimited(dev, "failed to clear watchdog alarm: %d\n", ret);
+		return IRQ_NONE;
+	}
+
+	dev_warn_ratelimited(dev, "watchdog alarm expired\n");
+
+	return IRQ_HANDLED;
+}
+
+/* Leave INTB routed if the watchdog core kept the counter running. */
+static void pcf8525_wdt_cleanup(void *data)
+{
+	struct pcf8525 *pcf8525 = data;
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	if (watchdog_active(&pcf8525->wdd) ||
+	    watchdog_hw_running(&pcf8525->wdd))
+		return;
+
+	/* Detach WDTF from INTB before the managed IRQ is released. */
+	regmap_set_bits(pcf8525->regmap, PCF8525_REG_INTB_MASK1,
+			PCF8525_MASK1_WD_CD);
+}
+
+static int pcf8525_watchdog_config(struct pcf8525 *pcf8525)
+{
+	struct regmap *regmap = pcf8525->regmap;
+	int ret;
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	/* Isolate every INTB source before touching watchdog state. */
+	ret = regmap_set_bits(regmap, PCF8525_REG_INTB_MASK1,
+			      PCF8525_MASK1_ALL);
+	if (ret)
+		return ret;
+
+	ret = regmap_set_bits(regmap, PCF8525_REG_INTB_MASK2,
+			      PCF8525_MASK2_TSIE);
+	if (ret)
+		return ret;
+
+	ret = regmap_set_bits(regmap, PCF8525_REG_INTA_MASK1,
+			      PCF8525_MASK1_WD_CD);
+	if (ret)
+		return ret;
+
+	/* WD_VAL is write-only, so establish a known stopped state. */
+	ret = regmap_write(regmap, PCF8525_REG_WD_VAL, PCF8525_WD_VAL_STOP);
+	if (ret)
+		return ret;
+
+	/* Select the 1/4 Hz clock and keep WD_CD disabled until .start(). */
+	ret = regmap_update_bits(regmap, PCF8525_REG_WD_CTL,
+				 PCF8525_WD_CTL_WD_CD | PCF8525_WD_CTL_TF_MASK,
+				 FIELD_PREP(PCF8525_WD_CTL_TF_MASK,
+					    PCF8525_WD_TF_QUARTER_HZ));
+	if (ret)
+		return ret;
+
+	ret = pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_WDTF, 0);
+	if (ret)
+		return ret;
+
+	/* All INTB sources are quiescent; switch the physical pin last. */
+	return regmap_clear_bits(regmap, PCF8525_REG_CLKOUT,
+				 PCF8525_CLKOUT_CLKOE);
+}
+
+static void pcf8525_restore_clkout(void *data)
+{
+	struct pcf8525 *pcf8525 = data;
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	if (regmap_assign_bits(pcf8525->regmap, PCF8525_REG_CLKOUT,
+			       PCF8525_CLKOUT_CLKOE, pcf8525->clkout_enabled))
+		dev_warn_ratelimited(pcf8525->wdd.parent,
+				     "failed to restore CLKOUT\n");
+}
+
+static int pcf8525_watchdog_init(struct device *dev, struct pcf8525 *pcf8525)
+{
+	struct watchdog_device *wdd = &pcf8525->wdd;
+	unsigned int val;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_WATCHDOG) || pcf8525->irq_intb <= 0)
+		return 0;
+
+	wdd->parent = dev;
+	scoped_guard(mutex, &pcf8525->io_lock) {
+		ret = regmap_read(pcf8525->regmap, PCF8525_REG_CLKOUT, &val);
+		if (ret)
+			return ret;
+		pcf8525->clkout_enabled = !!(val & PCF8525_CLKOUT_CLKOE);
+	}
+
+	ret = devm_add_action_or_reset(dev, pcf8525_restore_clkout, pcf8525);
+	if (ret)
+		return ret;
+
+	ret = pcf8525_watchdog_config(pcf8525);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to configure watchdog\n");
+
+	ret = devm_request_threaded_irq(dev, pcf8525->irq_intb, NULL,
+					pcf8525_wdt_irq, IRQF_ONESHOT,
+					"pcf8525-wdt", dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request INTB IRQ\n");
+
+	wdd->info = &pcf8525_wdt_info;
+	wdd->ops = &pcf8525_wdt_ops;
+	wdd->min_timeout = pcf8525_wdt_val_to_timeout(PCF8525_WD_VAL_MIN);
+	wdd->max_timeout = pcf8525_wdt_val_to_timeout(PCF8525_WD_VAL_MAX);
+	wdd->status = WATCHDOG_NOWAYOUT_INIT_STATUS;
+	wdd->timeout = PCF8525_WD_DEFAULT_TIMEOUT_S;
+	watchdog_init_timeout(wdd, 0, dev);
+	watchdog_set_drvdata(wdd, pcf8525);
+	pcf8525_wdt_set_timeout(wdd, wdd->timeout);
+	watchdog_stop_on_reboot(wdd);
+	watchdog_stop_on_unregister(wdd);
+	watchdog_stop_ping_on_suspend(wdd);
+
+	/* Unregister the watchdog, detach INTB, then free the IRQ. */
+	ret = devm_add_action_or_reset(dev, pcf8525_wdt_cleanup, pcf8525);
+	if (ret)
+		return ret;
+
+	ret = devm_watchdog_register_device(dev, wdd);
+	if (ret)
+		return ret;
+
+	devm_remove_action(dev, pcf8525_restore_clkout, pcf8525);
+
+	return 0;
+}
+
 static int pcf8525_get_inta_irq(struct i2c_client *client)
 {
 	struct fwnode_handle *fwnode = dev_fwnode(&client->dev);
@@ -835,6 +1197,30 @@ static int pcf8525_get_inta_irq(struct i2c_client *client)
 	return fwnode_irq_get(fwnode, index);
 }
 
+static int pcf8525_get_intb_irq(struct i2c_client *client)
+{
+	struct fwnode_handle *fwnode = dev_fwnode(&client->dev);
+	int index, irq;
+
+	if (fwnode_property_present(fwnode, "interrupt-names")) {
+		index = fwnode_property_match_string(fwnode, "interrupt-names", "intb");
+		if (index == -ENODATA)
+			return 0;
+		if (index < 0)
+			return index;
+
+		return fwnode_irq_get(fwnode, index);
+	}
+
+	/* With no interrupt-names, INTB is the optional second interrupt. */
+	irq = fwnode_irq_get(fwnode, 1);
+	if (irq == -ENOENT || irq == -EINVAL || irq == -ENODATA ||
+	    irq == -ENXIO || irq == -EOVERFLOW)
+		return 0;
+
+	return irq;
+}
+
 static int pcf8525_mask_irqs_inta(struct pcf8525 *pcf8525)
 {
 	int ret;
@@ -941,6 +1327,54 @@ static int pcf8525_setup_wakeup_only(struct device *dev,
 	return pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_AF, 0);
 }
 
+static int pcf8525_suspend(struct device *dev)
+{
+	struct pcf8525 *pcf8525 = dev_get_drvdata(dev);
+	int ret = 0;
+
+	if (!IS_ENABLED(CONFIG_WATCHDOG) || pcf8525->irq_intb <= 0)
+		return 0;
+
+	disable_irq(pcf8525->irq_intb);
+
+	scoped_guard(mutex, &pcf8525->io_lock) {
+		if (watchdog_active(&pcf8525->wdd) ||
+		    watchdog_hw_running(&pcf8525->wdd)) {
+			pcf8525->wdt_rearm_pending = true;
+			ret = regmap_set_bits(pcf8525->regmap, PCF8525_REG_INTB_MASK1,
+					      PCF8525_MASK1_WD_CD);
+			if (ret)
+				pcf8525_wdt_restore(pcf8525);
+		}
+	}
+
+	if (ret)
+		enable_irq(pcf8525->irq_intb);
+
+	return ret;
+}
+
+static int pcf8525_resume(struct device *dev)
+{
+	struct pcf8525 *pcf8525 = dev_get_drvdata(dev);
+	int ret = 0;
+
+	if (!IS_ENABLED(CONFIG_WATCHDOG) || pcf8525->irq_intb <= 0)
+		return 0;
+
+	scoped_guard(mutex, &pcf8525->io_lock) {
+		if (watchdog_active(&pcf8525->wdd) ||
+		    watchdog_hw_running(&pcf8525->wdd))
+			ret = pcf8525_wdt_restore(pcf8525);
+	}
+
+	enable_irq(pcf8525->irq_intb);
+
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(pcf8525_pm_ops, pcf8525_suspend, pcf8525_resume);
+
 static int pcf8525_init_wakeup(struct i2c_client *client, int irq, bool wakeup)
 {
 	struct device *dev = &client->dev;
@@ -1022,6 +1456,13 @@ static int pcf8525_probe(struct i2c_client *client)
 		return dev_err_probe(dev, irq, "failed to get INTA IRQ\n");
 	pcf8525->irq_inta = irq;
 
+	if (IS_ENABLED(CONFIG_WATCHDOG)) {
+		pcf8525->irq_intb = pcf8525_get_intb_irq(client);
+		if (pcf8525->irq_intb < 0)
+			return dev_err_probe(dev, pcf8525->irq_intb,
+					     "failed to get INTB IRQ\n");
+	}
+
 	/* Isolate stale and unused INTA sources before enabling timestamps. */
 	if (irq > 0 || wakeup) {
 		scoped_guard(mutex, &pcf8525->io_lock)
@@ -1107,6 +1548,10 @@ static int pcf8525_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = pcf8525_watchdog_init(dev, pcf8525);
+	if (ret)
+		return ret;
+
 	return 0;
 }
 
@@ -1126,6 +1571,7 @@ static struct i2c_driver pcf8525_driver = {
 	.driver = {
 		.name = "rtc-pcf8525",
 		.of_match_table = pcf8525_of_match,
+		.pm = pm_sleep_ptr(&pcf8525_pm_ops),
 	},
 	.probe = pcf8525_probe,
 	.id_table = pcf8525_i2c_id,
-- 
2.34.1

