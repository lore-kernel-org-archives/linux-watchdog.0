Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244894;
	b=5goXMYTor7NV/dkXaNIB+unUgMfuhNf4Xuya7LVn3Xy+ptkqAC2h9QL8NeCxEFi7khmS
	 AXmaAZ3Q1xr2LjMGFSjpxE/EKuKZryNQGp8eSCb9YwfKmOzkM6RLu/tTgYGnXD6jgYbHz
	 OkYnc3TtucEZAzjVpMKn5OxNj1x6R3zYWVB/SKSib9xgXpsdTWYbp8EQDTOiz6AWh4/AD
	 g+RAmFsIpVcwd/54SnQgIRXhXpsrXFdBj7pq25Lg1nFUo/KOR5C670D5Afll9MgWfA01a
	 vMmBpUV+xA+rS4dlv6FRVpUkJmehOShcUclTTkkreGS+HWZCymf7ny2c/sMaDg2NiNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244894;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F2jdT9cvJ6eMSSROjvTfux9hJope7+ILZa4WgmogQ1o=;
	b=qVLfNMNLSooEZc8vx0cbI8BGYn7NWz3liXxIuI1uHut2AEnIUtuH3BA9WQ63mhKCKH3q
	 +uIL7NZZ/fppkD42UIvOCCBaEYKaRz3vGGQYzfECVvON0SVAnHq3PVPCeHXzQIF/cvxzJ
	 4NnRpqZfHlSyPxT1QgqmGnOj1AphNs9htQR27Ss3yx3FMD+ArCcmGE9dxDU0k1ldSRiPG
	 tXWwFMa/jkzO3Bx53J5A94NwRmlysjCrH+yS/SEIOuExy7Nr1rt5jfNQvfC0p+Ar4UJlz
	 eaclmqfeVinhkH53QPUmAYzm1sXBkhn3MnuKHqkzDSOHQWM8D1rd8g7mM91CprMuapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=dQUVF7gj;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0634606A32D;
	Mon, 14 Dec 2026 10:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0634606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=dQUVF7gj
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 7FBDF6000096;
	Mon, 14 Dec 2026 11:41:32 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L3x9vSx_4sOp; Mon, 14 Dec 2026 11:41:31 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id 0D7FF600009F;
	Mon, 14 Dec 2026 11:41:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 0D7FF600009F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797244891;
	bh=F2jdT9cvJ6eMSSROjvTfux9hJope7+ILZa4WgmogQ1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dQUVF7gj7uHl65kxICTFwBn90MMQl1i2mqcCQBJVrTKdYfzNbXfzTPHxtmEDAWXy8
	 qGxdfZSYrS5uNPCFCsnynDZ29ZxeiPWi+Tidc9SbV5DoTyTUqWusLGMJPlO0lXmleW
	 YSDQ+meV63Dj1BI5Pz9JZx6w8Te6NQHm+HC9py/h0a8Jqe/OQ7zupmFIxMgXCyV+DC
	 WCLqq+ZSfJOjrkSAEgxaN/ftPw3cY0UeIkmxbY+b7te1KfEn4JtvXeuAJotZMOO5Dg
	 UHid6Rpoj6bsqOV0Z0rAvwMd0+qd+h8hlq7/FJ+V1Rpa00GxEriXs4JJRfDkCmMY4N
	 zcGlYOHWh3PZQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C60AC18000A6;
	Mon, 14 Dec 2026 18:41:27 +0800 (+08)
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
Subject: [PATCH v9 3/4] rtc: pcf8525: Add watchdog support
Date: Mon, 14 Dec 2026 16:11:15 +0530
Message-Id: <20261214104116.8216-4-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
References: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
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
 drivers/rtc/rtc-pcf8525.c | 406 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 408 insertions(+), 2 deletions(-)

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
index 2075f44d6820..4b975ea54ac0 100644
--- a/drivers/rtc/rtc-pcf8525.c
+++ b/drivers/rtc/rtc-pcf8525.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * NXP PCF8525 RTC driver with alarm and timestamp support.
+ * NXP PCF8525 RTC driver with alarm, timestamp and watchdog support.
  *
  * Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8525.pdf
  */
@@ -19,8 +19,10 @@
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
@@ -29,6 +31,7 @@
 #include <linux/sysfs.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/watchdog.h>
 
 #define PCF8525_REG_CTRL1		0x00
 #define PCF8525_REG_CTRL2		0x01
@@ -52,7 +55,11 @@
 
 #define PCF8525_REG_INTA_MASK1		0x28
 #define PCF8525_REG_INTA_MASK2		0x29
+#define PCF8525_REG_INTB_MASK1		0x2A
+#define PCF8525_REG_INTB_MASK2		0x2B
 
+#define PCF8525_REG_WD_CTL		0x2C
+#define PCF8525_REG_WD_VAL		0x2D
 #define PCF8525_REG_TEMP		0x2E
 
 #define PCF8525_CTRL1_STOP		BIT(5)
@@ -79,6 +86,7 @@
 #define PCF8525_CTRL5_XTL_TYP		BIT(0)
 
 #define PCF8525_CLKOUT_OTPR		BIT(4)
+#define PCF8525_CLKOUT_CLKOE		BIT(3)
 
 #define PCF8525_TS_CTL1_TSM		BIT(7)
 #define PCF8525_TS_CTL1_TSOFF		BIT(6)
@@ -93,10 +101,21 @@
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
 
@@ -107,6 +126,7 @@
 
 struct pcf8525 {
 	struct rtc_device *rtc;
+	struct watchdog_device wdd;
 	struct regmap *regmap;
 	struct mutex io_lock;	/* serializes chip I/O and the TS1 cache */
 	time64_t ts;
@@ -115,6 +135,8 @@ struct pcf8525 {
 	bool irq_reporting;
 	bool otp_pending;
 	int irq_inta;
+	int irq_intb;
+	bool wdt_rearm_pending;
 };
 
 static const struct regmap_config pcf8525_regmap_cfg = {
@@ -788,6 +810,302 @@ static const struct rtc_class_ops pcf8525_rtc_ops = {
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
+/* Re-enable the output of a running watchdog; never stop it. */
+static int pcf8525_wdt_restore(struct pcf8525 *pcf8525)
+{
+	struct regmap *regmap = pcf8525->regmap;
+	int ret, route_ret;
+
+	lockdep_assert_held(&pcf8525->io_lock);
+
+	pcf8525->wdt_rearm_pending = true;
+
+	ret = pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_WDTF, 0);
+	if (!ret)
+		ret = pcf8525_wdt_reload(&pcf8525->wdd);
+	if (!ret)
+		ret = regmap_set_bits(regmap, PCF8525_REG_WD_CTL,
+				      PCF8525_WD_CTL_WD_CD);
+
+	route_ret = regmap_clear_bits(regmap, PCF8525_REG_INTB_MASK1,
+				      PCF8525_MASK1_WD_CD);
+	if (!ret)
+		ret = route_ret;
+	if (!ret)
+		pcf8525->wdt_rearm_pending = false;
+
+	return ret;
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
+/*
+ * Mask the alarm route; stopping the counter is left to the watchdog core,
+ * which honours nowayout.
+ */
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
+static int pcf8525_watchdog_init(struct device *dev, struct pcf8525 *pcf8525)
+{
+	struct watchdog_device *wdd = &pcf8525->wdd;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_WATCHDOG) || pcf8525->irq_intb <= 0)
+		return 0;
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
+	wdd->parent = dev;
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
+	return devm_watchdog_register_device(dev, wdd);
+}
+
 static int pcf8525_get_inta_irq(struct i2c_client *client)
 {
 	struct fwnode_handle *fwnode = dev_fwnode(&client->dev);
@@ -806,6 +1124,30 @@ static int pcf8525_get_inta_irq(struct i2c_client *client)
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
@@ -912,6 +1254,56 @@ static int pcf8525_setup_wakeup_only(struct device *dev,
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
+	/* Let the INTB thread finish before the I2C bus suspends. */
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
+	/* On error the next keepalive retries the restore. */
+	enable_irq(pcf8525->irq_intb);
+
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(pcf8525_pm_ops, pcf8525_suspend, pcf8525_resume);
+
 /*
  * The I2C core may have made INTB the wake IRQ. Drop it, but keep a
  * dedicated wake IRQ.
@@ -998,6 +1390,13 @@ static int pcf8525_probe(struct i2c_client *client)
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
@@ -1050,6 +1449,10 @@ static int pcf8525_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = pcf8525_watchdog_init(dev, pcf8525);
+	if (ret)
+		return ret;
+
 	/* Wakeup must be set up before registering so wakealarm is exposed. */
 	ret = pcf8525_init_wakeup(client, irq, wakeup);
 	if (ret)
@@ -1103,6 +1506,7 @@ static struct i2c_driver pcf8525_driver = {
 	.driver = {
 		.name = "rtc-pcf8525",
 		.of_match_table = pcf8525_of_match,
+		.pm = pm_sleep_ptr(&pcf8525_pm_ops),
 	},
 	.probe = pcf8525_probe,
 	.id_table = pcf8525_i2c_id,
-- 
2.34.1

