Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705392;
	b=hh6NTBsvDEZJyKLnaRu8kkZ9FSmubRfjZMD1JjR1TA+att0fQmHXWfMp4m+b5HTVaHwr
	 40m2l6Xg0K+hnDBV41mYn6GE+pkZGVPKPW3U4eeTr/iSKNsaEIrFoM9ndjvbDpbtsvlYV
	 KjAo9My0QkW2GR9GEr9MuZG7zys2xln/7AGQ95Wr+/RxES9pwD2XTrL7U1qAtK/EMj0Hu
	 ggcDhfsEGw9Org9kW2I6124aEFgVfJ+aMuYQyueT7t32DAgLahfIZhSHz/hOWG2g4PXz2
	 xXxIGk2WXP0rzVIzbO29aehoT/6vbLE+vo1/gI2ZwoHtce6s9AA/xB0k9k4/kZ1r+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705392;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VsGgJCFcFxIhxSy/y9MtRQ9pgbNnnjGysAi3OUAGW7Q=;
	b=hq/76/xI9G6sRvLBkUrHAFgiBsK8jTr1nIL/N6dTdwRfR2dBdO3a9IEPGzlAO9RI3/Xp
	 s0TTZc/3Ppun/e+9vp3pdiGTcNh5cwrrn275Gn64Qh2Im+RfVZbepLEVLQDzte2Dadu35
	 MXePZDDuOIsg8mloWzunqn/NARtFvBRrRvX4RS3rIP+D5H5wUEfW0m7/3foOuiNgrnPm0
	 zm54crOgzS6FRor6PcmPoEaEs90otrJGMmqNs8S6EFIO3GjmJfuQrCWWQRajuaG2O12Ir
	 C+ecK/GDEuV2TBl5s5H/GmJRSpqUYcdRnRBHC/5LigIxRNVwIOgWgHFdr9kSzmJ1njQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=CmMo2SWV;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290BE606A6A2;
	Thu, 31 Dec 2026 08:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290BE606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=CmMo2SWV
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 91A91600009F;
	Thu, 31 Dec 2026 09:23:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2S9T97ZJNCD6; Thu, 31 Dec 2026 09:23:07 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id B2C3B600009D;
	Thu, 31 Dec 2026 09:23:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com B2C3B600009D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798705387;
	bh=VsGgJCFcFxIhxSy/y9MtRQ9pgbNnnjGysAi3OUAGW7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CmMo2SWV1WrbPoq/y8LZDUGXSYMUIpeOyOwPgpgh8re10jwfmji50WRbYoj+GOBzy
	 02wGW+epmiZUJq0oeR43t6jMp2SkuXUWOOgh5l7DoXIO/kxDFzSXpPV2fdvlGuJx6A
	 sVMOJ1RmKm/8NomUXBi7a1MLR75BA3TCOpY5KnjVgBVw0je3TwqO9Rgf6S/cJ7d8GW
	 B8rToofhO4qkKVP6Uzb2/fFFg6cctinwTvDHgP6cWJ92T11dokC64utcWufgx85s7e
	 3GsHRMovV2CjRzsUbVKH2GsbopKhhTJxUaYbZ7RYAAoqad9IIqA0OHNlh2vi64YmVX
	 6JwSmX5kP6JaQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 7F30B18000B3;
	Thu, 31 Dec 2026 16:23:03 +0800 (+08)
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
Subject: [PATCH v10 4/4] hwmon: Add NXP PCF8525 temperature sensor support
Date: Thu, 31 Dec 2026 13:52:47 +0530
Message-Id: <20261231082247.1969688-5-shivprakash.gupta@nxp.com>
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

Let the RTC driver create an auxiliary device for the temperature
sensor. Use the parent regmap and its I/O mutex to keep sensor reads
and interval updates out of the OTP refresh sequence. Use the RTC ID
to distinguish multiple sensors.

Expose temp1_input and update_interval. Bound the requested interval
before selecting the nearest supported conversion period.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
---
 Documentation/hwmon/index.rst         |   1 +
 Documentation/hwmon/pcf8525.rst       |  27 ++++
 MAINTAINERS                           |   3 +
 drivers/hwmon/Kconfig                 |  12 ++
 drivers/hwmon/Makefile                |   1 +
 drivers/hwmon/pcf8525.c               | 182 ++++++++++++++++++++++++++
 drivers/rtc/rtc-pcf8525.c             |  26 +++-
 include/linux/platform_data/pcf8525.h |  22 ++++
 8 files changed, 270 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/hwmon/pcf8525.rst
 create mode 100644 drivers/hwmon/pcf8525.c
 create mode 100644 include/linux/platform_data/pcf8525.h

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 199ca79621e9..73dd3f339ca0 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -224,6 +224,7 @@ Hardware Monitoring Kernel Drivers
    occ
    pc87360
    pc87427
+   pcf8525
    pcf8591
    pim4328
    pli1209bc
diff --git a/Documentation/hwmon/pcf8525.rst b/Documentation/hwmon/pcf8525.rst
new file mode 100644
index 000000000000..1233508de803
--- /dev/null
+++ b/Documentation/hwmon/pcf8525.rst
@@ -0,0 +1,27 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+Kernel driver pcf8525
+=====================
+
+Supported chips
+
+  * NXP PCF8525
+
+    Datasheet https://www.nxp.com/docs/en/data-sheet/PCF8525.pdf
+
+Description
+-----------
+
+The rtc-pcf8525 driver creates an auxiliary device for the temperature
+sensor. Enable CONFIG_RTC_DRV_PCF8525 and CONFIG_SENSORS_PCF8525 to
+expose the measurements through hwmon.
+
+Sysfs entries
+-------------
+
+================  =========================================================
+temp1_input       Chip temperature in millidegrees Celsius, 1 degree steps.
+update_interval   Measurement interval in milliseconds. Writes select the
+                  nearest of 60000, 120000, 240000, 480000, 960000 and
+                  1920000. This also sets the compensation interval.
+================  =========================================================
diff --git a/MAINTAINERS b/MAINTAINERS
index 391e9e645090..3531c87d0bbc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20313,7 +20313,10 @@ L:	linux-rtc@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-class-rtc-pcf8525
 F:	Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
+F:	Documentation/hwmon/pcf8525.rst
+F:	drivers/hwmon/pcf8525.c
 F:	drivers/rtc/rtc-pcf8525.c
+F:	include/linux/platform_data/pcf8525.h
 
 NXP PF5300/PF5301/PF5302 PMIC REGULATOR DEVICE DRIVER
 M:	Woodrow Douglass <wdouglass@carnegierobotics.com>
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 37d8611932f1..b45787168caf 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1961,6 +1961,18 @@ config SENSORS_NZXT_SMART2
 
 source "drivers/hwmon/occ/Kconfig"
 
+config SENSORS_PCF8525
+	tristate "NXP PCF8525 temperature sensor"
+	depends on RTC_DRV_PCF8525
+	select AUXILIARY_BUS
+	help
+	  Expose chip temperature and update_interval for the NXP PCF8525
+	  RTC. The sensor resolution is one degree Celsius and the
+	  measurement interval ranges from 1 to 32 minutes.
+
+	  To build this driver as a module, choose M here. The module
+	  will be called pcf8525.
+
 config SENSORS_PCF8591
 	tristate "Philips PCF8591 ADC/DAC"
 	depends on I2C
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261..84bc30ec8b82 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -202,6 +202,7 @@ obj-$(CONFIG_SENSORS_NZXT_KRAKEN3) += nzxt-kraken3.o
 obj-$(CONFIG_SENSORS_NZXT_SMART2) += nzxt-smart2.o
 obj-$(CONFIG_SENSORS_PC87360)	+= pc87360.o
 obj-$(CONFIG_SENSORS_PC87427)	+= pc87427.o
+obj-$(CONFIG_SENSORS_PCF8525)	+= pcf8525.o
 obj-$(CONFIG_SENSORS_PCF8591)	+= pcf8591.o
 obj-$(CONFIG_SENSORS_POLARFIRE_SOC_TVS)  += tvs-mpfs.o
 obj-$(CONFIG_SENSORS_POWERZ)	+= powerz.o
diff --git a/drivers/hwmon/pcf8525.c b/drivers/hwmon/pcf8525.c
new file mode 100644
index 000000000000..2803795329c8
--- /dev/null
+++ b/drivers/hwmon/pcf8525.c
@@ -0,0 +1,182 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* NXP PCF8525 temperature sensor */
+
+#include <linux/array_size.h>
+#include <linux/auxiliary_bus.h>
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/hwmon.h>
+#include <linux/lockdep.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_data/pcf8525.h>
+#include <linux/regmap.h>
+#include <linux/util_macros.h>
+
+static const int pcf8525_hwmon_interval_ms[] = {
+	32 * 60 * 1000,
+	16 * 60 * 1000,
+	8 * 60 * 1000,
+	4 * 60 * 1000,
+	2 * 60 * 1000,
+	60 * 1000,
+};
+
+static int pcf8525_hwmon_read_interval(struct pcf8525_hwmon_data *data, long *val)
+{
+	unsigned int regval;
+	unsigned int tcr;
+	int ret;
+
+	lockdep_assert_held(data->io_lock);
+
+	ret = regmap_read(data->regmap, PCF8525_REG_CLKOUT, &regval);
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
+static int pcf8525_hwmon_write_interval(struct pcf8525_hwmon_data *data, long val)
+{
+	unsigned int tcr;
+
+	lockdep_assert_held(data->io_lock);
+
+	val = clamp_val(val, 60 * 1000, 32 * 60 * 1000);
+
+	tcr = find_closest_descending(val, pcf8525_hwmon_interval_ms,
+				      ARRAY_SIZE(pcf8525_hwmon_interval_ms));
+
+	return regmap_update_bits(data->regmap, PCF8525_REG_CLKOUT,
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
+	struct pcf8525_hwmon_data *data = dev_get_drvdata(dev);
+	unsigned int regval;
+	int ret;
+
+	guard(mutex)(data->io_lock);
+
+	switch (type) {
+	case hwmon_chip:
+		if (attr == hwmon_chip_update_interval)
+			return pcf8525_hwmon_read_interval(data, val);
+		break;
+	case hwmon_temp:
+		if (attr != hwmon_temp_input)
+			break;
+
+		ret = regmap_read(data->regmap, PCF8525_REG_TEMP, &regval);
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
+	struct pcf8525_hwmon_data *data = dev_get_drvdata(dev);
+
+	guard(mutex)(data->io_lock);
+
+	if (type == hwmon_chip && attr == hwmon_chip_update_interval)
+		return pcf8525_hwmon_write_interval(data, val);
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
+static int pcf8525_hwmon_probe(struct auxiliary_device *auxdev,
+			       const struct auxiliary_device_id *id)
+{
+	struct device *dev = &auxdev->dev;
+	struct pcf8525_hwmon_data *data = dev_get_platdata(dev);
+	struct device *hwmon_dev;
+	int ret;
+
+	/* Clearing TEMP_RD_EN enables the digital readout. */
+	scoped_guard(mutex, data->io_lock)
+		ret = regmap_clear_bits(data->regmap, PCF8525_REG_CTRL5,
+					PCF8525_CTRL5_TEMP_RD_EN);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable temperature readout\n");
+
+	hwmon_dev = devm_hwmon_device_register_with_info(dev, "pcf8525", data,
+							 &pcf8525_hwmon_chip_info,
+							 NULL);
+
+	return PTR_ERR_OR_ZERO(hwmon_dev);
+}
+
+static const struct auxiliary_device_id pcf8525_hwmon_ids[] = {
+	{ .name = "rtc_pcf8525.hwmon" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, pcf8525_hwmon_ids);
+
+static struct auxiliary_driver pcf8525_hwmon_driver = {
+	.name = "pcf8525-hwmon",
+	.probe = pcf8525_hwmon_probe,
+	.id_table = pcf8525_hwmon_ids,
+};
+module_auxiliary_driver(pcf8525_hwmon_driver);
+
+MODULE_DESCRIPTION("NXP PCF8525 temperature sensor");
+MODULE_LICENSE("GPL");
diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
index 04f1df44f18e..d5928e59204e 100644
--- a/drivers/rtc/rtc-pcf8525.c
+++ b/drivers/rtc/rtc-pcf8525.c
@@ -2,6 +2,7 @@
 /* NXP PCF8525 RTC driver */
 /* Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8525.pdf */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/bcd.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
@@ -19,6 +20,7 @@
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/platform_data/pcf8525.h>
 #include <linux/pm.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/pm_wakeup.h>
@@ -34,7 +36,6 @@
 #define PCF8525_REG_CTRL2		0x01
 #define PCF8525_REG_CTRL3		0x02
 #define PCF8525_REG_CTRL4		0x03
-#define PCF8525_REG_CTRL5		0x04
 #define PCF8525_REG_RESET		0x05
 
 #define PCF8525_REG_100THS		0x06
@@ -42,8 +43,6 @@
 
 #define PCF8525_REG_ALM_SEC		0x0E
 
-#define PCF8525_REG_CLKOUT		0x15
-
 #define PCF8525_REG_TS_CTL1		0x16
 #define PCF8525_REG_TS1_SEC		0x17
 #define PCF8525_REG_TS2_SEC		0x1E
@@ -57,7 +56,6 @@
 
 #define PCF8525_REG_WD_CTL		0x2C
 #define PCF8525_REG_WD_VAL		0x2D
-#define PCF8525_REG_TEMP		0x2E
 
 #define PCF8525_CTRL1_STOP		BIT(5)
 #define PCF8525_CTRL1_12_24		BIT(2)
@@ -136,6 +134,7 @@ struct pcf8525 {
 	int irq_intb;
 	bool wdt_rearm_pending;
 	bool clkout_enabled;
+	struct pcf8525_hwmon_data hwmon_data;
 };
 
 static const struct regmap_config pcf8525_regmap_cfg = {
@@ -1179,6 +1178,23 @@ static int pcf8525_watchdog_init(struct device *dev, struct pcf8525 *pcf8525)
 	return 0;
 }
 
+static void pcf8525_hwmon_register(struct device *dev, struct pcf8525 *pcf8525)
+{
+	struct auxiliary_device *auxdev;
+
+	if (!IS_ENABLED(CONFIG_SENSORS_PCF8525))
+		return;
+
+	pcf8525->hwmon_data.regmap = pcf8525->regmap;
+	pcf8525->hwmon_data.io_lock = &pcf8525->io_lock;
+
+	auxdev = __devm_auxiliary_device_create(dev, KBUILD_MODNAME, "hwmon",
+						&pcf8525->hwmon_data,
+						pcf8525->rtc->id);
+	if (!auxdev)
+		dev_warn(dev, "failed to create hwmon auxiliary device\n");
+}
+
 static int pcf8525_get_inta_irq(struct i2c_client *client)
 {
 	struct fwnode_handle *fwnode = dev_fwnode(&client->dev);
@@ -1552,6 +1568,8 @@ static int pcf8525_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	pcf8525_hwmon_register(dev, pcf8525);
+
 	return 0;
 }
 
diff --git a/include/linux/platform_data/pcf8525.h b/include/linux/platform_data/pcf8525.h
new file mode 100644
index 000000000000..cfb3b7d39995
--- /dev/null
+++ b/include/linux/platform_data/pcf8525.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _LINUX_PLATFORM_DATA_PCF8525_H
+#define _LINUX_PLATFORM_DATA_PCF8525_H
+
+#include <linux/bits.h>
+
+struct mutex;
+struct regmap;
+
+#define PCF8525_REG_CTRL5		0x04
+#define PCF8525_REG_CLKOUT		0x15
+#define PCF8525_REG_TEMP		0x2E
+#define PCF8525_CTRL5_TEMP_RD_EN	BIT(2)
+#define PCF8525_CLKOUT_TCR_MASK		GENMASK(7, 5)
+
+/* All chip I/O, including temperature reads, must hold the same lock. */
+struct pcf8525_hwmon_data {
+	struct regmap *regmap;
+	struct mutex *io_lock;	/* protects the shared regmap */
+};
+
+#endif
-- 
2.34.1

