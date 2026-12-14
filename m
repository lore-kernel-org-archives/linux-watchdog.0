Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244897;
	b=156omQK338kZHJxcvKqVgl7LK/5ng3UbZvoQRll8SXU/UUFRD3qmTowEL4sd0mWInWhe
	 LtZQwSMTNuLB1tJe1GiIByEfPilJZuuMTJDvVPJvzDMvwn28WZOgxe7YCOeAwVHLkIosE
	 R68PnfvT9RIPcNiAHGMRzHts4JMVZPpkYOXWznMpj04uBAQxPu7bHvUEUfGqS37sSun1S
	 fFbEnyzktwUENU/RQ13DJFhwutciZvaHBZ6t2gB8Kfr5NTa9J0Li/B35xzBOEzRdM6Kv/
	 M0GDHEXVkZTjlitcfMovgu3kGvotKqxO5L66KQfF0xhq0bpqM5s3334OHy8mjYtquRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244897;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IP3XFPcC2p+1gnj4VrenJHa0SUhyAGi7oLv+4smQyKY=;
	b=JtT0/H2iarXVQ6Bg+18I1zM89Gkgraf5L5NRx1VPf5vTVZYuez3U1x3cnW62vPmyc2Ju
	 AMiqA8ASE8z9U3AhUz5rUzo+fVomP21bb3O3VpER82DBPzUGPkdqUCLnHo5og7mumgQY1
	 9sGFGXoW6TjYkjUZRDa5Tt6DJsbEC1lPWHdvdnZIBjhNeXTahdvgelx42gjGTwyAhJfmh
	 gar2m8eolmN56yEB9UxEMuFfNaRDa1/sN+RQojEnfL//yRPa91mWvNwCd1kcPuhGkOUtB
	 dFd8kdvRja40OeMuvEdpjqU+WD8TEuj4ygUC9VTIkJ+8WASU5MeQm0Xxo1wuWEh2rlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=orheNdud;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E83606A33C;
	Mon, 14 Dec 2026 10:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E83606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=orheNdud
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 6D25360000B4;
	Mon, 14 Dec 2026 11:41:35 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ucGlFYrVqw97; Mon, 14 Dec 2026 11:41:34 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id F10C56000093;
	Mon, 14 Dec 2026 11:41:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com F10C56000093
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797244894;
	bh=IP3XFPcC2p+1gnj4VrenJHa0SUhyAGi7oLv+4smQyKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=orheNdudl62p3UGwrlgIcaK8S0fOv6tmC2IgVXa6oK1zVl3sA3Jiy191Xxge8KGad
	 kMOhqNTPe+/akN0taU8934U9H17zigMp/dB7FROgsWrmnjeemDYqfbRqqwJrCT3Z/g
	 jMA+MPgyWxVBrcWizey82tsOWLXPw0bsMFFRX2iCrERm4AtBo+t7WnmjrupIvfNxFG
	 VyzH3lFLxkB3Edm9zegGiUEeMWUBaUBNixzM7ocHmP6dwXgQB6gB8tfPhn3j4Y2mWi
	 d90Wtu6hWkFvg7e2kn+CN11N/9K4EyHEUV2izKjRwlLg0Dd07ym7aXDCrjVWb6Cyu5
	 23bGSA1U9KbuQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id B595118000AD;
	Mon, 14 Dec 2026 18:41:30 +0800 (+08)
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
Subject: [PATCH v9 4/4] rtc: pcf8525: Add temperature sensor support via hwmon
Date: Mon, 14 Dec 2026 16:11:16 +0530
Message-Id: <20261214104116.8216-5-shivprakash.gupta@nxp.com>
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

Expose the PCF8525 on-chip temperature sensor through the hwmon
subsystem as an optional feature controlled by
CONFIG_RTC_DRV_PCF8525_HWMON.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
---
 drivers/rtc/Kconfig       |  10 +++
 drivers/rtc/rtc-pcf8525.c | 160 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 169 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 68b17ad29ed4..17b0f2552f25 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -537,6 +537,16 @@ config RTC_DRV_PCF8525
 	  This driver can also be built as a module. If so, the module
 	  will be called rtc-pcf8525.
 
+config RTC_DRV_PCF8525_HWMON
+	bool "HWMON support for NXP PCF8525"
+	depends on RTC_DRV_PCF8525 && HWMON && !(RTC_DRV_PCF8525=y && HWMON=m)
+	default y
+	help
+	  Say Y here to expose the PCF8525 on-chip temperature sensor
+	  through the hwmon interface (temp1_input in millidegrees Celsius).
+	  The sensor resolution is 1 degree C.  The measurement interval is
+	  programmable from 1 to 32 minutes via hwmon update_interval.
+
 config RTC_DRV_PCF85363
 	tristate "NXP PCF85363"
 	select REGMAP_I2C
diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
index 4b975ea54ac0..9caadc2c7847 100644
--- a/drivers/rtc/rtc-pcf8525.c
+++ b/drivers/rtc/rtc-pcf8525.c
@@ -1,10 +1,11 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * NXP PCF8525 RTC driver with alarm, timestamp and watchdog support.
+ * NXP PCF8525 RTC driver with alarm, timestamp, watchdog and hwmon support.
  *
  * Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8525.pdf
  */
 
+#include <linux/array_size.h>
 #include <linux/bcd.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
@@ -14,6 +15,7 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/hwmon.h>
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/limits.h>
@@ -31,6 +33,7 @@
 #include <linux/sysfs.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/util_macros.h>
 #include <linux/watchdog.h>
 
 #define PCF8525_REG_CTRL1		0x00
@@ -83,8 +86,10 @@
 #define PCF8525_CTRL4_TSF		BIT(7)
 
 #define PCF8525_CTRL5_TSIE		BIT(7)
+#define PCF8525_CTRL5_TEMP_RD_EN	BIT(2)
 #define PCF8525_CTRL5_XTL_TYP		BIT(0)
 
+#define PCF8525_CLKOUT_TCR_MASK		GENMASK(7, 5)
 #define PCF8525_CLKOUT_OTPR		BIT(4)
 #define PCF8525_CLKOUT_CLKOE		BIT(3)
 
@@ -259,6 +264,157 @@ static int pcf8525_rtc_set_offset(struct device *dev, long offset)
 				 buf, sizeof(buf));
 }
 
+static const int pcf8525_hwmon_interval_ms[] = {
+	32 * 60 * 1000,
+	16 * 60 * 1000,
+	8 * 60 * 1000,
+	4 * 60 * 1000,
+	2 * 60 * 1000,
+	60 * 1000,
+};
+
+static int pcf8525_hwmon_read_interval(struct pcf8525 *pcf8525, long *val)
+{
+	unsigned int regval;
+	unsigned int tcr;
+	int ret;
+
+	lockdep_assert_held(&pcf8525->io_lock);
+
+	ret = regmap_read(pcf8525->regmap, PCF8525_REG_CLKOUT, &regval);
+	if (ret)
+		return ret;
+
+	/* TCR values 5 to 7 all select a period of one minute. */
+	tcr = min_t(unsigned int, FIELD_GET(PCF8525_CLKOUT_TCR_MASK, regval),
+		    ARRAY_SIZE(pcf8525_hwmon_interval_ms) - 1);
+	*val = pcf8525_hwmon_interval_ms[tcr];
+
+	return 0;
+}
+
+static int pcf8525_hwmon_write_interval(struct pcf8525 *pcf8525, long val)
+{
+	unsigned int tcr;
+
+	lockdep_assert_held(&pcf8525->io_lock);
+
+	val = clamp_val(val, 60 * 1000, 32 * 60 * 1000);
+
+	tcr = find_closest_descending(val, pcf8525_hwmon_interval_ms,
+				      ARRAY_SIZE(pcf8525_hwmon_interval_ms));
+
+	return regmap_update_bits(pcf8525->regmap, PCF8525_REG_CLKOUT,
+				  PCF8525_CLKOUT_TCR_MASK,
+				  FIELD_PREP(PCF8525_CLKOUT_TCR_MASK, tcr));
+}
+
+static umode_t pcf8525_hwmon_is_visible(const void *data,
+					enum hwmon_sensor_types type,
+					u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_chip:
+		if (attr == hwmon_chip_update_interval)
+			return 0644;
+		break;
+	case hwmon_temp:
+		if (attr == hwmon_temp_input)
+			return 0444;
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
+static int pcf8525_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+			      u32 attr, int channel, long *val)
+{
+	struct pcf8525 *pcf8525 = dev_get_drvdata(dev);
+	unsigned int regval;
+	int ret;
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	switch (type) {
+	case hwmon_chip:
+		if (attr == hwmon_chip_update_interval)
+			return pcf8525_hwmon_read_interval(pcf8525, val);
+		break;
+	case hwmon_temp:
+		if (attr != hwmon_temp_input)
+			break;
+
+		ret = regmap_read(pcf8525->regmap, PCF8525_REG_TEMP, &regval);
+		if (ret)
+			return ret;
+
+		*val = (s8)regval * 1000L;
+		return 0;
+	default:
+		break;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int pcf8525_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
+			       u32 attr, int channel, long val)
+{
+	struct pcf8525 *pcf8525 = dev_get_drvdata(dev);
+
+	guard(mutex)(&pcf8525->io_lock);
+
+	if (type == hwmon_chip && attr == hwmon_chip_update_interval)
+		return pcf8525_hwmon_write_interval(pcf8525, val);
+
+	return -EOPNOTSUPP;
+}
+
+static const struct hwmon_channel_info * const pcf8525_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(chip, HWMON_C_UPDATE_INTERVAL),
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
+	NULL
+};
+
+static const struct hwmon_ops pcf8525_hwmon_ops = {
+	.is_visible = pcf8525_hwmon_is_visible,
+	.read = pcf8525_hwmon_read,
+	.write = pcf8525_hwmon_write,
+};
+
+static const struct hwmon_chip_info pcf8525_hwmon_chip_info = {
+	.ops = &pcf8525_hwmon_ops,
+	.info = pcf8525_hwmon_info,
+};
+
+static void pcf8525_hwmon_register(struct device *dev, struct pcf8525 *pcf8525)
+{
+	struct device *hwmon_dev;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_RTC_DRV_PCF8525_HWMON))
+		return;
+
+	/* A cleared TEMP_RD_EN enables the digital readout in register 0x2e. */
+	scoped_guard(mutex, &pcf8525->io_lock)
+		ret = regmap_clear_bits(pcf8525->regmap, PCF8525_REG_CTRL5,
+					PCF8525_CTRL5_TEMP_RD_EN);
+	if (ret) {
+		dev_warn(dev, "failed to enable temperature readout: %d\n", ret);
+		return;
+	}
+
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, "pcf8525", pcf8525,
+							 &pcf8525_hwmon_chip_info,
+							 NULL);
+	if (IS_ERR(hwmon_dev))
+		dev_warn(dev, "failed to register hwmon device: %ld\n",
+			 PTR_ERR(hwmon_dev));
+}
+
 static int pcf8525_read_time(struct device *dev, struct rtc_time *tm)
 {
 	struct pcf8525 *pcf8525 = dev_get_drvdata(dev);
@@ -1487,6 +1643,8 @@ static int pcf8525_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	pcf8525_hwmon_register(dev, pcf8525);
+
 	return 0;
 }
 
-- 
2.34.1

