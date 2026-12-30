Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661019;
	b=EvREcy2XE/d+N/ZE58MbQwlhkiEdW4bOvanz0PFoR8tk0jiGogjs3r2MAMZsnrwLZdR7
	 /WfX/Wmx/Xvy3p9gCPaI2SAhjhVtwFlYFBNVDiPSO0NlY4uvseVpnsJk05+IZvoZ+plwT
	 vKwUKht4lR4uV0W3G8yJa8drA8cefFs0Q0ltNs4ryPZiBkN2bsdciT5HV8giUcivecQag
	 OkIyGv93+U9u9oNUxU5eOHcHH976VXYYMtVUKZqyrT2fyOtSMIEkXFTLXX1ZusMmKtWnE
	 ctnQkoUkO+0u7QkX38Uig/sOW3k50j7nJsQXARvel10dNQoe4mXGyMQLI8CxiIA8U7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=b3D1nWAsiHgSrz7r61iHthPgbw4irhXdWbrBj27LRbA=;
	b=03o6G5sa/9b9AJYLibP6LGwUvNiB5TIeFuJSMQi+9bCW5qRYMyFqmz9tWUMt04Uaa4gN
	 hZzWFVpkvHBlYHTokviexE752IyAaTPkXC/lCu/NDqQJopZbh5QJ1YpknZoU9N5FYYKKi
	 FsGLiF6igFJZBdJqb4MnfphtWeu1/pHHHz+8fsVyIYiIKVJqGPOYMkFGGYRxCoCNyDWRM
	 ncJUqxQDdVUQkPkx3Q5+CNapjjxqTduv/CFCZM/t4AaNUt34rfWnofZMHUjgziqGtXaAD
	 tbe398D1HzV8MQbB7TZlS1NVVKwU7pAvPrBEIMjsHc4JBu8CIxcpCCl6GjMy5oId0lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=OEPrVcfY;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5D0606A69D;
	Wed, 30 Dec 2026 20:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5D0606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=OEPrVcfY
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 85171E835D9;
	Wed, 30 Dec 2026 21:03:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661017;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b3D1nWAsiHgSrz7r61iHthPgbw4irhXdWbrBj27LRbA=;
	b=OEPrVcfY/cIWH6I+c2KVCH9uP/wjnL85eAH+9SvUzVp6IrNLSTFPKKPBz/hHperijGrSBZ
	fCuML/dBNqkISZO+7OdWUgU1S07BfaLoSENNP5F8E+vKKGyfOC3wnqqgbl3yJLwwSYcikP
	gRidOZ6j3dUtxO9QzxOUfl1KjSXvTTtYbAI3nO8KAAP6KJR45x4LpAJ4lw09OBKUAfFPbS
	IBMRpVzb3ZRG4ezTKH0Wl8rKHCr5dUNh8kwhm/BwPJoj3iL0MZlnAad+tuIXbbUALo7imo
	S1d9bIWUK20ls/5AryTEHcLbcFIoCzsHecCrfzFeCtKyX1PvRMrO9pgHMwLyKQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id pJqvm70geFXu; Wed, 30 Dec 2026 21:03:37 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:03:36 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] hwmon: Add driver for the Hasivo switch management MCU
Date: Wed, 30 Dec 2026 21:03:08 +0100
Message-ID: <20261230200308.1903379-6-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230200308.1903379-1-github@szelinsky.de>
References: <20261230200308.1903379-1-github@szelinsky.de>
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

The management MCU on Hasivo switches reads two board temperatures and
drives the fan by itself. Add a driver so that user space can read the
temperatures and control the fan.

The MCU reports which temperature sensors the board has, and whether
it has a fan. Only those attributes are shown.

The fan has no tachometer, and the MCU can only turn it on or off, or
let its own regulation decide. So the driver offers only the manual and
automatic modes, and pwm1 is either 0 or 255. Writing pwm1 in automatic
mode fails with -EBUSY, as the MCU would overwrite it anyway. Mode 0
(fan at full speed) is not offered. It would be the same as manual mode
with pwm1 at 255, and it would read back as that.

A fan mode set by user space stays in effect after the driver is gone,
even across a reboot, so a fan that was turned off would stay off. To
prevent that, the driver puts the fan into automatic mode when it
loads, when it is unbound and when the system shuts down.

The registers come from the stock switch firmware. An earlier version
of this driver is used in OpenWrt on several Hasivo switches.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 Documentation/hwmon/hasivo-mcu-hwmon.rst |  55 ++++
 Documentation/hwmon/index.rst            |   1 +
 MAINTAINERS                              |   2 +
 drivers/hwmon/Kconfig                    |  11 +
 drivers/hwmon/Makefile                   |   1 +
 drivers/hwmon/hasivo-mcu-hwmon.c         | 390 +++++++++++++++++++++++
 6 files changed, 460 insertions(+)
 create mode 100644 Documentation/hwmon/hasivo-mcu-hwmon.rst
 create mode 100644 drivers/hwmon/hasivo-mcu-hwmon.c

diff --git a/Documentation/hwmon/hasivo-mcu-hwmon.rst b/Documentation/hwmon/hasivo-mcu-hwmon.rst
new file mode 100644
index 000000000000..8a5c5ea14a34
--- /dev/null
+++ b/Documentation/hwmon/hasivo-mcu-hwmon.rst
@@ -0,0 +1,55 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+Kernel driver hasivo-mcu-hwmon
+==============================
+
+Supported chips:
+
+  * Management MCU on Hasivo Ethernet switches
+
+    Prefix: 'hasivo_mcu'
+
+    Datasheet: not available
+
+Author:
+  Carlo Szelinsky <github@szelinsky.de>
+
+Description
+-----------
+
+Many Hasivo switches have an STCmicro STC8 microcontroller on the I2C
+bus, which runs Hasivo firmware. Among other things, it reads two board
+temperatures and drives the fan by itself. This driver handles that
+part of the MCU. The simple MFD I2C driver creates it.
+
+The MCU reports which temperature sensors the board has, and whether it
+has a fan. Only those attributes are shown.
+
+The fan has no tachometer, and the MCU can only turn it on or off. So
+pwm1 is either 0 or 255. In automatic mode, pwm1 shows whether the MCU
+drives the fan right now. It does not show whether the fan really turns.
+
+The fan mode stays in effect even across a reboot. So the driver puts
+the fan into automatic mode when it loads, when it is unbound and when
+the system shuts down.
+
+Sysfs entries
+-------------
+
+======================= ===================================================
+temp1_input		CPU temperature, in millidegrees Celsius (1 degree
+			steps)
+temp1_label		"CPU"
+temp2_input		System temperature, in millidegrees Celsius (1
+			degree steps)
+temp2_label		"System"
+pwm1_enable		Fan mode, read/write:
+
+			- 1: manual, pwm1 sets the fan
+			- 2: automatic, the MCU sets the fan
+
+			Switching to manual keeps the fan as it is.
+pwm1			Fan state, read/write: 0 = off, 255 = on. Values
+			below 128 turn the fan off, other values turn it
+			on. Writing fails with -EBUSY in automatic mode.
+======================= ===================================================
diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index cf684203fab6..d2b6e797b6e4 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -93,6 +93,7 @@ Hardware Monitoring Kernel Drivers
    gpd-fan
    gxp-fan-ctrl
    hac300s
+   hasivo-mcu-hwmon
    hih6130
    honor-fmi
    hp-wmi-sensors
diff --git a/MAINTAINERS b/MAINTAINERS
index e2190abd9175..e47fb4f276bc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11947,6 +11947,8 @@ HASIVO SWITCH MANAGEMENT MCU
 M:	Carlo Szelinsky <github@szelinsky.de>
 S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml
+F:	Documentation/hwmon/hasivo-mcu-hwmon.rst
+F:	drivers/hwmon/hasivo-mcu-hwmon.c
 F:	drivers/watchdog/hasivo_mcu_wdt.c
 
 HDPVR USB VIDEO ENCODER DRIVER
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 5d908c976ad6..f7f9a31a9d9a 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -846,6 +846,17 @@ config SENSORS_GXP_FAN_CTRL
 	  The GXP controls fan function via the CPLD through the use of PWM
 	  registers. This driver enables pwm setting of the fans.
 
+config SENSORS_HASIVO_MCU
+	tristate "Hasivo switch management MCU"
+	depends on MFD_HASIVO_MGMT_MCU || COMPILE_TEST
+	select REGMAP
+	help
+	  If you say yes here you get support for the temperature sensors
+	  and the fan of the management MCU on Hasivo Ethernet switches.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called hasivo-mcu-hwmon.
+
 config SENSORS_HIH6130
 	tristate "Honeywell Humidicon HIH-6130 humidity/temperature sensor"
 	depends on I2C
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index f5938615370a..8aa9dea672e4 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -97,6 +97,7 @@ obj-$(CONFIG_SENSORS_GSC)	+= gsc-hwmon.o
 obj-$(CONFIG_SENSORS_GPD)	+= gpd-fan.o
 obj-$(CONFIG_SENSORS_GPIO_FAN)	+= gpio-fan.o
 obj-$(CONFIG_SENSORS_GXP_FAN_CTRL) += gxp-fan-ctrl.o
+obj-$(CONFIG_SENSORS_HASIVO_MCU)	+= hasivo-mcu-hwmon.o
 obj-$(CONFIG_SENSORS_HIH6130)	+= hih6130.o
 obj-$(CONFIG_SENSORS_HS3001)	+= hs3001.o
 obj-$(CONFIG_SENSORS_HTU31)	+= htu31.o
diff --git a/drivers/hwmon/hasivo-mcu-hwmon.c b/drivers/hwmon/hasivo-mcu-hwmon.c
new file mode 100644
index 000000000000..c8707c8925fe
--- /dev/null
+++ b/drivers/hwmon/hasivo-mcu-hwmon.c
@@ -0,0 +1,390 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Hardware monitoring driver for the Hasivo switch management MCU
+ *
+ * The MCU reads two board temperatures and drives the fan by itself. The
+ * host can read the temperatures and pick one of three fan modes: auto,
+ * on or off. There is no tachometer. The fan status register only shows
+ * what the MCU drives, not whether the fan really turns.
+ *
+ * The registers come from the stock switch firmware:
+ *
+ *   0x01/0x02  CPU temperature: sign (non-zero = negative), degrees C
+ *   0x03/0x04  system temperature: sign, degrees C
+ *   0xfa       fan control: 0x4f = auto, 0x5f = on, 0x40 = off
+ *   0xfb       fan status, what the MCU drives: 0x4f = on in auto mode,
+ *              0x5f = forced on, 0x40 = off
+ *   0xfd       firmware revision, differs between boards
+ *   0xfe       capabilities: bit 6 = fan present, bits 5:0 = sensors
+ *
+ * Other values of 0xfa and 0xfb are not known, so the driver reports them
+ * as an error instead of guessing.
+ *
+ * Copyright (C) 2026 Carlo Szelinsky <github@szelinsky.de>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/dev_printk.h>
+#include <linux/device/devres.h>
+#include <linux/device-id/platform.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/hwmon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/types.h>
+
+#define HASIVO_MCU_REG_CPU_TEMP_SIGN	0x01
+#define HASIVO_MCU_REG_CPU_TEMP		0x02
+#define HASIVO_MCU_REG_SYS_TEMP_SIGN	0x03
+#define HASIVO_MCU_REG_SYS_TEMP		0x04
+#define HASIVO_MCU_REG_FAN_CTRL		0xfa
+#define HASIVO_MCU_REG_FAN_STATUS	0xfb
+#define HASIVO_MCU_REG_REVISION		0xfd
+#define HASIVO_MCU_REG_CAPS		0xfe
+
+#define HASIVO_MCU_CAPS_FAN		BIT(6)
+#define HASIVO_MCU_CAPS_TEMP		GENMASK(5, 0)
+#define HASIVO_MCU_CAPS_TEMP_NONE	1
+#define HASIVO_MCU_CAPS_TEMP_SYS_ONLY	2
+
+#define HASIVO_MCU_FAN_AUTO		0x4f
+#define HASIVO_MCU_FAN_ON		0x5f
+#define HASIVO_MCU_FAN_OFF		0x40
+
+enum {
+	HASIVO_MCU_TEMP_CPU,
+	HASIVO_MCU_TEMP_SYS,
+};
+
+struct hasivo_mcu_hwmon {
+	struct device *dev;
+	struct regmap *regmap;
+	struct device *hwmon;
+	bool shutting_down;
+	bool has_fan;
+	bool has_cpu_temp;
+	bool has_sys_temp;
+};
+
+static int hasivo_mcu_read_temp(struct hasivo_mcu_hwmon *hw, int channel,
+				long *val)
+{
+	unsigned int sign_reg, temp_reg, sign, new_sign, temp;
+	int ret;
+
+	if (channel == HASIVO_MCU_TEMP_CPU) {
+		sign_reg = HASIVO_MCU_REG_CPU_TEMP_SIGN;
+		temp_reg = HASIVO_MCU_REG_CPU_TEMP;
+	} else {
+		sign_reg = HASIVO_MCU_REG_SYS_TEMP_SIGN;
+		temp_reg = HASIVO_MCU_REG_SYS_TEMP;
+	}
+
+	ret = regmap_read(hw->regmap, sign_reg, &sign);
+	if (ret)
+		return ret;
+	ret = regmap_read(hw->regmap, temp_reg, &temp);
+	if (ret)
+		return ret;
+
+	/*
+	 * Sign and value are two registers, and the MCU may update them
+	 * between the reads. So read the sign again. If it changed, read
+	 * the value again as well, like lm90 does.
+	 */
+	ret = regmap_read(hw->regmap, sign_reg, &new_sign);
+	if (ret)
+		return ret;
+	if (new_sign != sign) {
+		ret = regmap_read(hw->regmap, temp_reg, &temp);
+		if (ret)
+			return ret;
+	}
+
+	*val = (new_sign ? -(long)temp : (long)temp) * 1000;
+	return 0;
+}
+
+/* Whether the fan runs: in auto mode only the status register knows */
+static int hasivo_mcu_read_pwm(struct hasivo_mcu_hwmon *hw, long *val)
+{
+	unsigned int state;
+	int ret;
+
+	ret = regmap_read(hw->regmap, HASIVO_MCU_REG_FAN_CTRL, &state);
+	if (ret)
+		return ret;
+	if (state == HASIVO_MCU_FAN_AUTO) {
+		ret = regmap_read(hw->regmap, HASIVO_MCU_REG_FAN_STATUS,
+				  &state);
+		if (ret)
+			return ret;
+	}
+
+	switch (state) {
+	case HASIVO_MCU_FAN_AUTO:	/* status: on, driven by the MCU */
+	case HASIVO_MCU_FAN_ON:
+		*val = 255;
+		return 0;
+	case HASIVO_MCU_FAN_OFF:
+		*val = 0;
+		return 0;
+	default:
+		return -EIO;
+	}
+}
+
+static umode_t hasivo_mcu_is_visible(const void *data,
+				     enum hwmon_sensor_types type, u32 attr,
+				     int channel)
+{
+	const struct hasivo_mcu_hwmon *hw = data;
+
+	switch (type) {
+	case hwmon_temp:
+		if (channel == HASIVO_MCU_TEMP_CPU && !hw->has_cpu_temp)
+			return 0;
+		if (channel == HASIVO_MCU_TEMP_SYS && !hw->has_sys_temp)
+			return 0;
+		return 0444;
+	case hwmon_pwm:
+		return hw->has_fan ? 0644 : 0;
+	default:
+		return 0;
+	}
+}
+
+static int hasivo_mcu_read(struct device *dev, enum hwmon_sensor_types type,
+			   u32 attr, int channel, long *val)
+{
+	struct hasivo_mcu_hwmon *hw = dev_get_drvdata(dev);
+	unsigned int ctrl;
+	int ret;
+
+	switch (type) {
+	case hwmon_temp:
+		return hasivo_mcu_read_temp(hw, channel, val);
+	case hwmon_pwm:
+		if (attr == hwmon_pwm_input)
+			return hasivo_mcu_read_pwm(hw, val);
+
+		ret = regmap_read(hw->regmap, HASIVO_MCU_REG_FAN_CTRL, &ctrl);
+		if (ret)
+			return ret;
+		switch (ctrl) {
+		case HASIVO_MCU_FAN_AUTO:
+			*val = 2;
+			return 0;
+		case HASIVO_MCU_FAN_ON:
+		case HASIVO_MCU_FAN_OFF:
+			*val = 1;
+			return 0;
+		default:
+			return -EIO;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int hasivo_mcu_read_string(struct device *dev,
+				  enum hwmon_sensor_types type, u32 attr,
+				  int channel, const char **str)
+{
+	*str = channel == HASIVO_MCU_TEMP_CPU ? "CPU" : "System";
+	return 0;
+}
+
+static int hasivo_mcu_write(struct device *dev, enum hwmon_sensor_types type,
+			    u32 attr, int channel, long val)
+{
+	struct hasivo_mcu_hwmon *hw = dev_get_drvdata(dev);
+	unsigned int ctrl;
+	bool known;
+	long pwm;
+	int ret;
+
+	/* Shutdown gave the fan back to the MCU, keep it that way */
+	if (hw->shutting_down)
+		return -ENODEV;
+
+	ret = regmap_read(hw->regmap, HASIVO_MCU_REG_FAN_CTRL, &ctrl);
+	if (ret)
+		return ret;
+	/* An unknown mode can only be left by going back to automatic */
+	known = ctrl == HASIVO_MCU_FAN_AUTO || ctrl == HASIVO_MCU_FAN_ON ||
+		ctrl == HASIVO_MCU_FAN_OFF;
+
+	if (attr == hwmon_pwm_enable) {
+		switch (val) {
+		case 1:
+			if (!known)
+				return -EIO;
+			if (ctrl != HASIVO_MCU_FAN_AUTO)
+				return 0;
+			/* Keep the fan as the MCU drives it right now */
+			ret = hasivo_mcu_read_pwm(hw, &pwm);
+			if (ret)
+				return ret;
+			ctrl = pwm ? HASIVO_MCU_FAN_ON : HASIVO_MCU_FAN_OFF;
+			break;
+		case 2:
+			ctrl = HASIVO_MCU_FAN_AUTO;
+			break;
+		default:
+			return -EINVAL;
+		}
+	} else {
+		if (val < 0 || val > 255)
+			return -EINVAL;
+		if (!known)
+			return -EIO;
+		/* In auto mode the MCU decides */
+		if (ctrl == HASIVO_MCU_FAN_AUTO)
+			return -EBUSY;
+		/* The fan is either on or off */
+		ctrl = val >= 128 ? HASIVO_MCU_FAN_ON : HASIVO_MCU_FAN_OFF;
+	}
+
+	return regmap_write(hw->regmap, HASIVO_MCU_REG_FAN_CTRL, ctrl);
+}
+
+static const struct hwmon_channel_info * const hasivo_mcu_info[] = {
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL),
+	HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT | HWMON_PWM_ENABLE),
+	NULL
+};
+
+static const struct hwmon_ops hasivo_mcu_hwmon_ops = {
+	.is_visible = hasivo_mcu_is_visible,
+	.read = hasivo_mcu_read,
+	.read_string = hasivo_mcu_read_string,
+	.write = hasivo_mcu_write,
+};
+
+static const struct hwmon_chip_info hasivo_mcu_chip_info = {
+	.ops = &hasivo_mcu_hwmon_ops,
+	.info = hasivo_mcu_info,
+};
+
+static void hasivo_mcu_fan_auto(void *data)
+{
+	struct hasivo_mcu_hwmon *hw = data;
+	int ret;
+
+	/* If this fails, the fan may stay off, so say so */
+	ret = regmap_write(hw->regmap, HASIVO_MCU_REG_FAN_CTRL,
+			   HASIVO_MCU_FAN_AUTO);
+	if (ret)
+		dev_warn(hw->dev, "failed to set fan to automatic mode: %d\n",
+			 ret);
+}
+
+static int hasivo_mcu_hwmon_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct hasivo_mcu_hwmon *hw;
+	unsigned int rev, caps, temp;
+	int ret;
+
+	hw = devm_kzalloc_obj(dev, *hw);
+	if (!hw)
+		return -ENOMEM;
+
+	hw->dev = dev;
+	hw->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!hw->regmap)
+		return dev_err_probe(dev, -ENODEV, "no parent regmap\n");
+
+	/*
+	 * The revision differs between boards, and the stock firmware does
+	 * not check it. Only 0x00 and 0xff are rejected, as they mean that
+	 * the MCU does not answer.
+	 */
+	ret = regmap_read(hw->regmap, HASIVO_MCU_REG_REVISION, &rev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read revision\n");
+	if (rev == 0x00 || rev == 0xff)
+		return dev_err_probe(dev, -ENODEV, "MCU does not answer\n");
+
+	ret = regmap_read(hw->regmap, HASIVO_MCU_REG_CAPS, &caps);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read capabilities\n");
+
+	temp = caps & HASIVO_MCU_CAPS_TEMP;
+	hw->has_fan = caps & HASIVO_MCU_CAPS_FAN;
+	hw->has_sys_temp = temp != HASIVO_MCU_CAPS_TEMP_NONE;
+	hw->has_cpu_temp = hw->has_sys_temp &&
+			   temp != HASIVO_MCU_CAPS_TEMP_SYS_ONLY;
+
+	dev_dbg(dev, "revision 0x%02x, capabilities 0x%02x\n", rev, caps);
+
+	/* Nothing to monitor on this board */
+	if (!hw->has_fan && !hw->has_sys_temp)
+		return -ENODEV;
+
+	/*
+	 * A fan mode set by user space stays in effect after the driver is
+	 * gone, even across a reboot. So a fan that was turned off would
+	 * stay off. Start in automatic mode, as a reboot without shutdown
+	 * may have left another mode. Give control back to the MCU when the
+	 * driver is unbound or the system shuts down.
+	 */
+	if (hw->has_fan) {
+		ret = regmap_write(hw->regmap, HASIVO_MCU_REG_FAN_CTRL,
+				   HASIVO_MCU_FAN_AUTO);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to set fan mode\n");
+
+		ret = devm_add_action_or_reset(dev, hasivo_mcu_fan_auto, hw);
+		if (ret)
+			return ret;
+	}
+
+	platform_set_drvdata(pdev, hw);
+
+	hw->hwmon = devm_hwmon_device_register_with_info(dev, "hasivo_mcu", hw,
+							 &hasivo_mcu_chip_info,
+							 NULL);
+	return PTR_ERR_OR_ZERO(hw->hwmon);
+}
+
+static void hasivo_mcu_hwmon_shutdown(struct platform_device *pdev)
+{
+	struct hasivo_mcu_hwmon *hw = platform_get_drvdata(pdev);
+
+	if (!hw->has_fan)
+		return;
+
+	/* Under the hwmon lock, so that no sysfs write can come after this */
+	guard(hwmon_lock)(hw->hwmon);
+	hw->shutting_down = true;
+	hasivo_mcu_fan_auto(hw);
+}
+
+static const struct platform_device_id hasivo_mcu_hwmon_id[] = {
+	{ .name = "hasivo-mcu-hwmon" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, hasivo_mcu_hwmon_id);
+
+static struct platform_driver hasivo_mcu_hwmon_driver = {
+	.driver = {
+		.name = "hasivo-mcu-hwmon",
+	},
+	.probe = hasivo_mcu_hwmon_probe,
+	.shutdown = hasivo_mcu_hwmon_shutdown,
+	.id_table = hasivo_mcu_hwmon_id,
+};
+module_platform_driver(hasivo_mcu_hwmon_driver);
+
+MODULE_AUTHOR("Carlo Szelinsky <github@szelinsky.de>");
+MODULE_DESCRIPTION("Hasivo switch management MCU hwmon driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

