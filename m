Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894428;
	b=k2Su/iWt+RCvBGpQ/aE5GrNoUhKuIDOqPntsPOiLa348ZIbQdcK3RFOH50/nXVHhbd7r
	 D4TMIF3lM7uEbTE0K9qzMsTg6x2VtaIfSQek+go4Fj+tV11fEHqaCXK/r0WFWCoh39NGL
	 MGT6qJ4dh+AAjOozfFL9yptYEHnMVe0aDTMhJdM6ZvPOv33RG/lbyCMIKHBbsQZhtYkXd
	 c4uODj73SLT7KhWgC1ZfkVcsF1g/TEbA25CtDeQ10VTOPbKkgal812ANEVqIx2sQUZLPT
	 QAD4QOChqqe4DByyI734+OArEETGkCWhNWlurtFr2FOIoxOANxXp2BsdhjVid7vxgyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zIUoruj3MeRcIyYVlD6g/Fx6K/7NPSGWdYSuPfCwLuQ=;
	b=Pur6hNnWqC15AGdu/E6ukeRaW+YmbjjdPgnZhSE4+R5t+K/rd5B77f062tzYqyzHPHP9
	 G0+5iTat95PlaP3IT+VGzgJJWJhZc2g9wZT/NPXwiKkcajCpTn/FbvbwUM7P0PqKXhucI
	 kYjrlTASXnAVCd6pWRy6+ce5vLWsTbpYSa60oaRet+ERnvNoPemi+/b2SMou0fHUVOfHV
	 7O5jCbTsW2sBylXl8o1HwxM5JzL2UoB4XF2uLo94c50zwiVBblCDRg2sKBfRy2yVWUypW
	 kC1LTaNae6cLo8fs11i1kmYY9xqfswG+cwiMdYs5w07GxRk3UERZrqYMWiAEgBvU0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QicVtcTd;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5822D606A329
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 09:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5822D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QicVtcTd
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1276978a91.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 01:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894428; x=1797499228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIUoruj3MeRcIyYVlD6g/Fx6K/7NPSGWdYSuPfCwLuQ=;
        b=QicVtcTd7n4USv9IhRAK+UeOgYqUELqKUaBCBZhJ9QcS1XVpZ/g/wxS0yzS/7wxTjP
         GZS7t6fIPgxWYb1p72QiXDRyE9hk6QDfvJ4rPhSDQkAIe7JfJpbDLZuNvp4UEu9A1lou
         jMIwTlaZNC5VIMnv2OZbf3mJipeB2PAxMtUy3T+Zy0+IHm2ouWcncjBcAc7PZRJtiUv7
         1iRn47bTlNZxL1ezMoBCDDR4NzNbeP1/95m2RMDeKpWKDxHffYjsoDn9FJdIVRkOIcXc
         NRUTTd7EZP76Ti8iq+FHNhYOYQTJIsBhU/6EekekUB1En+kLC5Xy9ZYOChIdVhHqz0/5
         clGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894428; x=1797499228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zIUoruj3MeRcIyYVlD6g/Fx6K/7NPSGWdYSuPfCwLuQ=;
        b=KxtvUxRXoy4rY8d3rdWD/gb/hJnofac3RPaYGztKOKQtWFK/OOy71MlIUxccqYckGM
         ViFskj4jlM2lcVRJ53lKvtSfKNdW9+5CtUk1bR4eObJxb1W2u6SKOCXUGI6OY07kN386
         SsJcL2V8vxdDh9bhvKHW5iGjlfdcZ03+RilKcYOA3k2x2gGuI/EOh1Pm0o4Cx8uSPnSm
         z3yl+ZbeL4LA8wT5i5iFVturfveZxtcGzoe4aDsl+IdSa/hnx4vHsUqIl/2PP5+HdGVN
         qYXSzmdRu182aIZXgzRM8cCddzi7djgqhMjCXNb5J5Vp6Xqg8ZdAhB5YgpJRVZwz3xGh
         yc4w==
X-Forwarded-Encrypted: i=1; AL+hErGwv5DKap3W8uc7mV2RD9ARI8uPAnFQNrYdAr+NSxWICNGjfr8A1li638pjKoCAtB0pnj6K7kAYCGoHp9+0LQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9uJn1ookX1ZP/9753tP3gy3YlQnCco4n5Gy/h+RVTxVmTkTJo
	a/dZzjNFZrjwrw4WmVgQYGAr+KNkClU4n6bhVsHCrlMGrj7Si27YSygx
X-Gm-Gg: AZFdTZcNUduMvJq0rT92/OAkFeQhPqzInaPyVLPiasPMJmh6YfVwXDB7vjynLe1ll66
	XD/6asAGwNAmghy0SCcVx2DmTvG7d5dbcpXeWiyjGfK/D2IgAaviaUZSbgyLzhH1osIXOom827U
	E1b3oCZ4xf8p68zPBfz7jxavChI925EUCSGTxP/zkmnqmuFZ/EjaPNa1Qa85zhrSBSE0SPELjVZ
	7e3JNlJRWMRA8TNlr2fEvq8JPYZWanF1X6bod/K8oUEXFtY/QsXHofCLcxwx1GF22XMuraO5ak7
	HOchY1TbTwPHt3m6cPHWwTEpln6ecXLydeLNMrdwekXKnRFHSKpDgTU8M+l+8hnvrDTwFGqnMsz
	zDAC/rhbZynnN1ylu50NSIiYrmuwg8+M70Zrs+Oa60ZgUD4T6sYLvatjDaMoeikrFroLB9yeBR0
	USab6RClJxkwDNhz03pkaLo08YfhaISfEdK65GWcvh/i4hxtR1PU6L3xo2JEpJ6EvXQtPwUJlP3
	GFQ9HE2qWeWyIM1nctHP0csgHTscZmAZaebrX930ZM19cY/XzufWjcNEQ7KnHVjvkSb49d5e3+R
	VPdUe81/DVmazWTPx9CYymSf6s5NVB7EI2hCYNC8hXqG9BIRucQASngmWXpB847GtlXRWZk=
X-Received: by 2002:a17:90b:48c1:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b86f52c46bmr5478572a91.42.1796894427663;
        Thu, 10 Dec 2026 01:20:27 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:27 -0800 (PST)
From: a0282524688@gmail.com
To: Ming Yu <tmyu0@nuvoton.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Andi Shyti <andi.shyti@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Lee Jones <lee@kernel.org>
Cc: Ming Yu <a0282524688@gmail.com>,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-can@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v11 06/13] mfd: nct6694: Move module type macros to shared header
Date: Thu, 10 Dec 2026 17:18:06 +0800
Message-Id: <20261210091813.2572606-7-a0282524688@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210091813.2572606-1-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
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

From: Ming Yu <a0282524688@gmail.com>

Each sub-device driver defines the module type used by its own
commands. The upcoming HIF transport also needs to recognise
NCT6694_RPT_MOD, as report accesses are served from a separate
register space rather than through the command mailbox.

Move all module types into the shared header so that the transports
and the sub-device drivers use a single set of definitions.

No functional change.

Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
Acked-by: Guenter Roeck <linux@roeck-us.net> # hwmon, watchdog
Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- Added Guenter's Acked-by for hwmon and watchdog.

Changes in v10:
- None.

Changes in v9:
- Added Andi's Reviewed-by.

Changes in v8:
- Reworded the commit message to explain why the transport needs the
  module types.

Changes in v7:
- None.

Changes in v6:
- None.

Changes in v5:
- Split from the monolithic v4 patch to follow the single logical change
  principle.

 drivers/gpio/gpio-nct6694.c         |  7 -------
 drivers/hwmon/nct6694-hwmon.c       | 21 ---------------------
 drivers/i2c/busses/i2c-nct6694.c    |  7 -------
 drivers/net/can/usb/nct6694_canfd.c |  6 ------
 drivers/rtc/rtc-nct6694.c           |  7 -------
 drivers/watchdog/nct6694_wdt.c      |  7 -------
 include/linux/mfd/nct6694.h         |  9 +++++++++
 7 files changed, 9 insertions(+), 55 deletions(-)

diff --git a/drivers/gpio/gpio-nct6694.c b/drivers/gpio/gpio-nct6694.c
index 9d51bf52e99a..b3eba9f344ef 100644
--- a/drivers/gpio/gpio-nct6694.c
+++ b/drivers/gpio/gpio-nct6694.c
@@ -13,13 +13,6 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
-/*
- * USB command module type for NCT6694 GPIO controller.
- * This defines the module type used for communication with the NCT6694
- * GPIO controller over the USB interface.
- */
-#define NCT6694_GPIO_MOD	0xFF
-
 #define NCT6694_GPIO_VER	0x90
 #define NCT6694_GPIO_VALID	0x110
 #define NCT6694_GPI_DATA	0x120
diff --git a/drivers/hwmon/nct6694-hwmon.c b/drivers/hwmon/nct6694-hwmon.c
index 32f96867635f..fde32010a66c 100644
--- a/drivers/hwmon/nct6694-hwmon.c
+++ b/drivers/hwmon/nct6694-hwmon.c
@@ -15,13 +15,6 @@
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 
-/*
- * USB command module type for NCT6694 report channel
- * This defines the module type used for communication with the NCT6694
- * report channel over the USB interface.
- */
-#define NCT6694_RPT_MOD			0xFF
-
 /* Report channel */
 /*
  * The report channel is used to report the status of the hardware monitor
@@ -38,13 +31,6 @@
 #define NCT6694_TIN_STS(x)		(0x6A + (x))
 #define NCT6694_FIN_STS(x)		(0x6E + (x))
 
-/*
- * USB command module type for NCT6694 HWMON controller.
- * This defines the module type used for communication with the NCT6694
- * HWMON controller over the USB interface.
- */
-#define NCT6694_HWMON_MOD		0x00
-
 /* Command 00h - Hardware Monitor Control */
 #define NCT6694_HWMON_CONTROL		0x00
 #define NCT6694_HWMON_CONTROL_SEL	0x00
@@ -53,13 +39,6 @@
 #define NCT6694_HWMON_ALARM		0x02
 #define NCT6694_HWMON_ALARM_SEL		0x00
 
-/*
- * USB command module type for NCT6694 PWM controller.
- * This defines the module type used for communication with the NCT6694
- * PWM controller over the USB interface.
- */
-#define NCT6694_PWM_MOD			0x01
-
 /* PWM Command - Manual Control */
 #define NCT6694_PWM_CONTROL		0x01
 #define NCT6694_PWM_CONTROL_SEL		0x00
diff --git a/drivers/i2c/busses/i2c-nct6694.c b/drivers/i2c/busses/i2c-nct6694.c
index 158a533dfba7..d3e2316ff53c 100644
--- a/drivers/i2c/busses/i2c-nct6694.c
+++ b/drivers/i2c/busses/i2c-nct6694.c
@@ -12,13 +12,6 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
-/*
- * USB command module type for NCT6694 I2C controller.
- * This defines the module type used for communication with the NCT6694
- * I2C controller over the USB interface.
- */
-#define NCT6694_I2C_MOD			0x03
-
 /* Command 00h - I2C Deliver */
 #define NCT6694_I2C_DELIVER		0x00
 #define NCT6694_I2C_DELIVER_SEL		0x00
diff --git a/drivers/net/can/usb/nct6694_canfd.c b/drivers/net/can/usb/nct6694_canfd.c
index e5f7f8849a73..262b4c26c9d4 100644
--- a/drivers/net/can/usb/nct6694_canfd.c
+++ b/drivers/net/can/usb/nct6694_canfd.c
@@ -18,12 +18,6 @@
 
 #define DEVICE_NAME "nct6694-canfd"
 
-/* USB command module type for NCT6694 CANfd controller.
- * This defines the module type used for communication with the NCT6694
- * CANfd controller over the USB interface.
- */
-#define NCT6694_CANFD_MOD			0x05
-
 /* Command 00h - CAN Setting and Initialization */
 #define NCT6694_CANFD_SETTING			0x00
 #define NCT6694_CANFD_SETTING_ACTIVE_CTRL1	BIT(0)
diff --git a/drivers/rtc/rtc-nct6694.c b/drivers/rtc/rtc-nct6694.c
index 501c364277d8..86a03f02515c 100644
--- a/drivers/rtc/rtc-nct6694.c
+++ b/drivers/rtc/rtc-nct6694.c
@@ -14,13 +14,6 @@
 #include <linux/rtc.h>
 #include <linux/slab.h>
 
-/*
- * USB command module type for NCT6694 RTC controller.
- * This defines the module type used for communication with the NCT6694
- * RTC controller over the USB interface.
- */
-#define NCT6694_RTC_MOD		0x08
-
 /* Command 00h - RTC Time */
 #define NCT6694_RTC_TIME	0x0000
 #define NCT6694_RTC_TIME_SEL	0x00
diff --git a/drivers/watchdog/nct6694_wdt.c b/drivers/watchdog/nct6694_wdt.c
index 57bcc1299973..94c630a9ced6 100644
--- a/drivers/watchdog/nct6694_wdt.c
+++ b/drivers/watchdog/nct6694_wdt.c
@@ -21,13 +21,6 @@
 
 #define NCT6694_WDT_MAX_DEVS		2
 
-/*
- * USB command module type for NCT6694 WDT controller.
- * This defines the module type used for communication with the NCT6694
- * WDT controller over the USB interface.
- */
-#define NCT6694_WDT_MOD			0x07
-
 /* Command 00h - WDT Setup */
 #define NCT6694_WDT_SETUP		0x00
 #define NCT6694_WDT_SETUP_SEL(idx)	(idx ? 0x01 : 0x00)
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index 2022b8fcc096..d752708c2a8d 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -8,6 +8,15 @@
 #ifndef __MFD_NCT6694_H
 #define __MFD_NCT6694_H
 
+#define NCT6694_HWMON_MOD	0x00
+#define NCT6694_PWM_MOD		0x01
+#define NCT6694_I2C_MOD		0x03
+#define NCT6694_CANFD_MOD	0x05
+#define NCT6694_WDT_MOD		0x07
+#define NCT6694_RTC_MOD		0x08
+#define NCT6694_RPT_MOD		0xFF
+#define NCT6694_GPIO_MOD	NCT6694_RPT_MOD
+
 #define NCT6694_VENDOR_ID	0x0416
 #define NCT6694_PRODUCT_ID	0x200B
 #define NCT6694_INT_IN_EP	0x01
-- 
2.34.1

