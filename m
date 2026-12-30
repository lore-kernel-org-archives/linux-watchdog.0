Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661018;
	b=uUrj0a++WbqOM71DbmmEpj/Fg9zi96AItHTAIOg3eKudGIx6z5SKTezU+OBs3fZqmDTj
	 0UAQxbQk7klbWvYV6KkgmtzPpEwxuEcRtrHG12a6rCjQkY3/filMTyLbD/1SVXO4V0bTV
	 VhuXdyF9H1F1AkqK/WWoKTQJz1js+I+t7lpBxPsx9K7KI4ewXhU3Nd7zBAptzt0vD3J6+
	 NIIrqONMsdo4Vi+Rv5/l1jSRGeQHF46LkQRUlItbo07vP+y3rgArxnnEmoDTT0cT2Lusv
	 XDyF/PmT/Daf94HGmM4d9Gl5/WZfasCVaFcbbdM+38JrJjeyt5uYZSVIwZ8Bj6rsmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qTW5PlwSz8+GD27/LSBaVeLWxFlO5k51NJAgPWaLNq4=;
	b=463Sv1MRP7Bn5PmC9bJhO08dsJTsozNC3CNiuse2nE9yngAfb7hin2wPoRT+X2UMgIiz
	 K2kmNSULrnoQobhZvNcCtOuX8FUu+HlJJqVz5DMSiyQ+3zq3n6M9NU3e2cfhI1X1lomCJ
	 rCk7Yyk2g7UyAaam/RtNUArslQE93KXVayX7aEqgYDgvMoXxxKgt0kdMhuKC81l1zk5gZ
	 8VhMb6xTArOtLW8RcLIeMFPr5boi6S5MCO9PIx2ChMyfpD4NyN2z4AtOIX2GbOUX1wY8H
	 eRCEsWTu0s9K+qEkO7F2k6PkSaZ+L/opWw/ZYRLGtGrW9Ugv/4hGw0dOYp/iaoTj8Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b="Q7f27/1Y";
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7FC606A6A5;
	Wed, 30 Dec 2026 20:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7FC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Q7f27/1Y
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id BDB91E835A5;
	Wed, 30 Dec 2026 21:03:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661015;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qTW5PlwSz8+GD27/LSBaVeLWxFlO5k51NJAgPWaLNq4=;
	b=Q7f27/1YqYNTzujpQOPycf3j8VhE6CMCH27PgZbi1hp84oUVg2C0a+N4zx9uQS6YuVHfL2
	bBbnJfNB4kujVuReMFaLjNhcxsGzylFZyzW2agmtgsjWy8kmzOwOUCj4UvgtMvu32yK8ZS
	9sIzAPZHrvOMQLCsyf2xJRBh5P+pCUwCIr+XE95yL7qdt1ipWuk/ie7oKWKRUs5l8qoL8u
	jL9h73iVStRkj41067lrW+cJK7l7wMCGsiu57SyhrZKqzShzxGVgpcNE1nQHZSYpfQVQUg
	uZb5WKQ7gMcu92F73QoCEIcueqLZiQScwpD13WUPBq8kbamENYnu1C+8kJ0Iyw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id FzQFcyWpvye0; Wed, 30 Dec 2026 21:03:35 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:03:34 +0100 (CET)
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
Subject: [PATCH 4/5] watchdog: Add Hasivo switch management MCU watchdog
Date: Wed, 30 Dec 2026 21:03:07 +0100
Message-ID: <20261230200308.1903379-5-github@szelinsky.de>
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

The management MCU on many Hasivo switches resets the board unless the
host pings it. Without a driver, the board resets 10 to 30 seconds
after the MCU is armed.

The protocol has no public documentation. It was found by reading the
stock switch firmware. An earlier version of this driver is used in
OpenWrt on several Hasivo switches.

The MCU firmware sets its own reset time, and the host cannot change
it. The exact value is not known: tests showed 10 to 30 seconds on some
boards, and it may differ on others. So the driver tells the watchdog
core that the hardware needs a ping at least every 4 seconds, which is
well below the shortest time seen. The core then pings the MCU every 2
seconds, like the stock firmware, and handles the timeout that user
space sets. The default is 15 seconds. The core sends its last ping 4
seconds before that timeout ends, and the MCU then waits its own 10 to
30 seconds. So with the default, the board resets 21 to 41 seconds
after the last ping from user space.

The MCU cannot report whether it is armed. It is normally armed when
Linux starts, but to be sure, the driver arms it at probe and marks it
as running. So the watchdog protects the board from the start.

The driver disarms the MCU on reboot, halt and power off, also with
nowayout. These boards cannot power off, so an armed MCU would
otherwise reset a halted board.

When the driver is unbound, or probe fails after arming, the driver
disarms the MCU again, unless nowayout is set. Otherwise nothing would
ping it any more, and the board would reset.

Co-developed-by: Manuel Stocker <mensi@mensi.ch>
Signed-off-by: Manuel Stocker <mensi@mensi.ch>
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 .../watchdog/watchdog-parameters.rst          |  12 +
 MAINTAINERS                                   |   1 +
 drivers/watchdog/Kconfig                      |  19 ++
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/hasivo_mcu_wdt.c             | 212 ++++++++++++++++++
 5 files changed, 245 insertions(+)
 create mode 100644 drivers/watchdog/hasivo_mcu_wdt.c

diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
index f648be2b77e2..93765d27774e 100644
--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -207,6 +207,18 @@ geodewdt:
 
 -------------------------------------------------
 
+hasivo_mcu_wdt:
+    timeout:
+	Watchdog timeout in seconds. The watchdog core pings the MCU
+	every 2 seconds and provides this timeout (default=15). The MCU
+	resets the board 10 to 30 seconds after the last ping, so the
+	reset comes up to about 26 seconds later than the timeout.
+    nowayout:
+	Watchdog cannot be stopped once started
+	(default=kernel config parameter)
+
+-------------------------------------------------
+
 i6300esb:
     heartbeat:
 	Watchdog heartbeat in seconds. (1<heartbeat<2046, default=30)
diff --git a/MAINTAINERS b/MAINTAINERS
index 9ee8da8eb3a7..e2190abd9175 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11947,6 +11947,7 @@ HASIVO SWITCH MANAGEMENT MCU
 M:	Carlo Szelinsky <github@szelinsky.de>
 S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml
+F:	drivers/watchdog/hasivo_mcu_wdt.c
 
 HDPVR USB VIDEO ENCODER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 304628c4074d..d52618c32ae5 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -284,6 +284,25 @@ config GPIO_WATCHDOG_ARCH_INITCALL
 	  arch_initcall.
 	  If in doubt, say N.
 
+config HASIVO_MCU_WATCHDOG
+	tristate "Hasivo switch management MCU watchdog"
+	depends on MFD_HASIVO_MGMT_MCU || COMPILE_TEST
+	select REGMAP
+	select WATCHDOG_CORE
+	help
+	  Watchdog driver for the management MCU found on many Hasivo
+	  Ethernet switches. The MCU resets the board unless the host
+	  pings it regularly. It resets the board 10 to 30 seconds after
+	  the last ping. So the reset comes up to about 26 seconds later
+	  than the watchdog timeout.
+
+	  If the driver loads late, the board may reset before it does.
+	  So the safe choice is to build this driver, MFD_HASIVO_MGMT_MCU
+	  and the driver of its I2C controller into the kernel.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called hasivo_mcu_wdt.
+
 config LENOVO_SE10_WDT
 	tristate "Lenovo SE10 Watchdog"
 	depends on (X86 && DMI) || COMPILE_TEST
diff --git a/drivers/watchdog/Makefile b/drivers/watchdog/Makefile
index 8504dce82add..0e012f27ae52 100644
--- a/drivers/watchdog/Makefile
+++ b/drivers/watchdog/Makefile
@@ -240,6 +240,7 @@ obj-$(CONFIG_MAX77620_WATCHDOG) += max77620_wdt.o
 obj-$(CONFIG_NCT6694_WATCHDOG) += nct6694_wdt.o
 obj-$(CONFIG_ZIIRAVE_WATCHDOG) += ziirave_wdt.o
 obj-$(CONFIG_SOFT_WATCHDOG) += softdog.o
+obj-$(CONFIG_HASIVO_MCU_WATCHDOG) += hasivo_mcu_wdt.o
 obj-$(CONFIG_MENF21BMC_WATCHDOG) += menf21bmc_wdt.o
 obj-$(CONFIG_MENZ069_WATCHDOG) += menz69_wdt.o
 obj-$(CONFIG_RAVE_SP_WATCHDOG) += rave-sp-wdt.o
diff --git a/drivers/watchdog/hasivo_mcu_wdt.c b/drivers/watchdog/hasivo_mcu_wdt.c
new file mode 100644
index 000000000000..2dd093c1488e
--- /dev/null
+++ b/drivers/watchdog/hasivo_mcu_wdt.c
@@ -0,0 +1,212 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Watchdog driver for the Hasivo switch management MCU
+ *
+ * The MCU resets the board unless the host pings it. Its firmware has no
+ * public documentation. The commands below come from the stock switch
+ * firmware:
+ *
+ *   arm:     0x4f -> reg 0x09 (unlock), then 0x4f -> reg 0x0a
+ *   disarm:  0x4f -> reg 0x09 (unlock), then 0x3f -> reg 0x0a
+ *   ping:    0xee -> reg 0x0b
+ *
+ * Copyright (C) 2026 Manuel Stocker <mensi@mensi.ch>
+ * Copyright (C) 2026 Carlo Szelinsky <github@szelinsky.de>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitops.h>
+#include <linux/dev_printk.h>
+#include <linux/device/devres.h>
+#include <linux/device-id/platform.h>
+#include <linux/errno.h>
+#include <linux/module.h>
+#include <linux/moduleparam.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/stringify.h>
+#include <linux/types.h>
+#include <linux/watchdog.h>
+
+#define HASIVO_WDT_REG_UNLOCK		0x09
+#define HASIVO_WDT_UNLOCK_MAGIC		0x4f
+
+#define HASIVO_WDT_REG_CMD		0x0a
+#define HASIVO_WDT_CMD_ARM		0x4f
+#define HASIVO_WDT_CMD_DISARM		0x3f
+
+#define HASIVO_WDT_REG_PING		0x0b
+#define HASIVO_WDT_PING_MAGIC		0xee
+
+/*
+ * The MCU firmware sets its own reset time, and the host cannot change
+ * it. The exact value is not known: tests showed 10 to 30 seconds on
+ * some boards, and it may be shorter on others. The stock firmware pings
+ * every 2 seconds.
+ *
+ * So tell the watchdog core that the hardware needs a ping at least
+ * every 4 seconds. The core then pings the MCU every 2 seconds, like the
+ * stock firmware, and provides the timeout that user space asks for.
+ */
+#define HASIVO_WDT_TIMEOUT		15
+#define HASIVO_WDT_HW_HEARTBEAT_MS	4000
+
+static unsigned int timeout;
+module_param(timeout, uint, 0);
+MODULE_PARM_DESC(timeout, "Watchdog timeout in seconds (default="
+		 __stringify(HASIVO_WDT_TIMEOUT) ")");
+
+static bool nowayout = WATCHDOG_NOWAYOUT;
+module_param(nowayout, bool, 0);
+MODULE_PARM_DESC(nowayout,
+		 "Watchdog cannot be stopped once started (default="
+		 __stringify(WATCHDOG_NOWAYOUT) ")");
+
+struct hasivo_mcu_wdt {
+	struct regmap *regmap;
+	struct watchdog_device wdd;
+};
+
+static int hasivo_mcu_wdt_cmd(struct hasivo_mcu_wdt *wdt, u8 cmd)
+{
+	/*
+	 * Write unlock and command as one regmap sequence, so that no
+	 * other user of the MCU can write in between.
+	 */
+	const struct reg_sequence seq[] = {
+		{ HASIVO_WDT_REG_UNLOCK, HASIVO_WDT_UNLOCK_MAGIC },
+		{ HASIVO_WDT_REG_CMD, cmd },
+	};
+
+	return regmap_multi_reg_write(wdt->regmap, seq, ARRAY_SIZE(seq));
+}
+
+static int hasivo_mcu_wdt_ping(struct watchdog_device *wdd)
+{
+	struct hasivo_mcu_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	return regmap_write(wdt->regmap, HASIVO_WDT_REG_PING,
+			    HASIVO_WDT_PING_MAGIC);
+}
+
+static int hasivo_mcu_wdt_start(struct watchdog_device *wdd)
+{
+	struct hasivo_mcu_wdt *wdt = watchdog_get_drvdata(wdd);
+	int ret;
+
+	ret = hasivo_mcu_wdt_cmd(wdt, HASIVO_WDT_CMD_ARM);
+	if (ret)
+		return ret;
+
+	/*
+	 * It is not known whether arming restarts the MCU timer, so ping
+	 * it as well.
+	 */
+	return hasivo_mcu_wdt_ping(wdd);
+}
+
+static int hasivo_mcu_wdt_stop(struct watchdog_device *wdd)
+{
+	struct hasivo_mcu_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	return hasivo_mcu_wdt_cmd(wdt, HASIVO_WDT_CMD_DISARM);
+}
+
+static void hasivo_mcu_wdt_disarm(void *data)
+{
+	struct hasivo_mcu_wdt *wdt = data;
+	int ret;
+
+	/* nowayout may also have been set at run time, through sysfs */
+	if (test_bit(WDOG_NO_WAY_OUT, &wdt->wdd.status))
+		return;
+
+	/* If disarming fails, the board will reset soon, so say why */
+	ret = hasivo_mcu_wdt_cmd(wdt, HASIVO_WDT_CMD_DISARM);
+	if (ret)
+		dev_warn(wdt->wdd.parent, "failed to disarm watchdog: %d\n",
+			 ret);
+}
+
+static const struct watchdog_info hasivo_mcu_wdt_info = {
+	.identity	= "Hasivo MCU Watchdog",
+	.options	= WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING |
+			  WDIOF_MAGICCLOSE,
+};
+
+static const struct watchdog_ops hasivo_mcu_wdt_ops = {
+	.owner		= THIS_MODULE,
+	.start		= hasivo_mcu_wdt_start,
+	.stop		= hasivo_mcu_wdt_stop,
+	.ping		= hasivo_mcu_wdt_ping,
+};
+
+static int hasivo_mcu_wdt_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct hasivo_mcu_wdt *wdt;
+	int ret;
+
+	wdt = devm_kzalloc_obj(dev, *wdt);
+	if (!wdt)
+		return -ENOMEM;
+
+	wdt->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!wdt->regmap)
+		return dev_err_probe(dev, -ENODEV, "no parent regmap\n");
+
+	wdt->wdd.info = &hasivo_mcu_wdt_info;
+	wdt->wdd.ops = &hasivo_mcu_wdt_ops;
+	wdt->wdd.parent = dev;
+	wdt->wdd.timeout = HASIVO_WDT_TIMEOUT;
+	wdt->wdd.max_hw_heartbeat_ms = HASIVO_WDT_HW_HEARTBEAT_MS;
+	watchdog_init_timeout(&wdt->wdd, timeout, dev);
+	watchdog_set_drvdata(&wdt->wdd, wdt);
+	watchdog_set_nowayout(&wdt->wdd, nowayout);
+	watchdog_stop_on_reboot(&wdt->wdd);
+	watchdog_stop_on_unregister(&wdt->wdd);
+
+	/*
+	 * Once the driver is gone, nothing pings the MCU any more. So unless
+	 * nowayout is set, disarm it when the driver is unbound or when probe
+	 * fails after arming. Otherwise the board would reset.
+	 */
+	ret = devm_add_action(dev, hasivo_mcu_wdt_disarm, wdt);
+	if (ret)
+		return ret;
+
+	/*
+	 * The MCU is normally already armed when Linux starts, but it cannot
+	 * tell us whether it is. So arm it here, to be sure. Then mark it as
+	 * running, so the watchdog core pings it until user space opens the
+	 * device. If it were only marked as running, nothing would ever arm
+	 * it.
+	 */
+	ret = hasivo_mcu_wdt_start(&wdt->wdd);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to arm watchdog\n");
+
+	set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
+
+	return devm_watchdog_register_device(dev, &wdt->wdd);
+}
+
+static const struct platform_device_id hasivo_mcu_wdt_id[] = {
+	{ .name = "hasivo-mcu-wdt" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, hasivo_mcu_wdt_id);
+
+static struct platform_driver hasivo_mcu_wdt_driver = {
+	.driver = {
+		.name = "hasivo-mcu-wdt",
+	},
+	.probe = hasivo_mcu_wdt_probe,
+	.id_table = hasivo_mcu_wdt_id,
+};
+module_platform_driver(hasivo_mcu_wdt_driver);
+
+MODULE_AUTHOR("Manuel Stocker <mensi@mensi.ch>");
+MODULE_AUTHOR("Carlo Szelinsky <github@szelinsky.de>");
+MODULE_DESCRIPTION("Hasivo switch management MCU watchdog driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

