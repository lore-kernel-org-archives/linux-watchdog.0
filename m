Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661016;
	b=HTDJ9AXWK3JHP9xgxlqK/nYWgGeRYhoK1D6d0iBzwpyC7X8OfEZdq4YhWqcYnRiRC4Rr
	 eAcbZpNH91B94UykXSnv0UbTm7cK47Jh9ejE9cigNtjNW5LDUNqSqCirMYQeF83z3UliU
	 I6h+FjzpQHILrfQpSFW9S3Blsg9LbuM29fB8vDF2QWWNdbu1pokLTMI07TFrB4bkx1zrI
	 FzeGZsUoSY5r05ialwlUKaVoH3aim3cZiRWbTEvQDF9zrKSDKiDQmFHUCvDKyste4C1Ca
	 pMBJWG/3iZP/tmn9PBCXcgle9ctQimSinlmvGUKlZjtg/bmTxIDjAuexqahoYloKB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=34T/jfAmNhsbVdqxD+B3gSKFD5h5LB2ehI+Aq+ZhmzI=;
	b=NljhKW/7tDY91TEurnATcijdRKb8MEjpkhvZWEkeN4oz86Q7gIZD7R0G7Jz5TqX3s49f
	 os4teWSdQr496Ha6z3fiToyCildGdEZL0j5ZMuPRBAHBeadiGbOCCZOJEvhWAxKYUN09A
	 FEig5z0mExMqKTKZcAyQP/f4topG5y4CdCikt7GFcFbOBq/ZJwnHjUxWI4W7+azjA6LFA
	 RLtIomlaz7R2tLRstJ7Y70KyVbGLHmUWkansrNnqvWvXh0/+Vz/09L7/nnB2ZHSO2hxDz
	 Ai9yEEKNX91Ztp9UmiJBk5lQOK1LSwFaakppwRQ5fOQRMPRJEw+cacnMilPeaJDz4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Ak9OdvCq;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EE8606A699;
	Wed, 30 Dec 2026 20:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EE8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Ak9OdvCq
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 148F8E8351A;
	Wed, 30 Dec 2026 21:03:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661014;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=34T/jfAmNhsbVdqxD+B3gSKFD5h5LB2ehI+Aq+ZhmzI=;
	b=Ak9OdvCqYoJ2gZyvgQ9PfemrzCLeQ6ZeN7IvSB5eHSygw9p0RhfWTcoExiJAIjuCo1SDh0
	9Yyc7BcbEY4lnBctaW56ADpNR1O+6CRrmpYSjwnyRgD+gxJosSVhSHpyqJNPGXOCWJzE5t
	jAlKDAXZtYR71gpO3PaOwe9XdiQjkwAKytpmTEhRlXgITCOG0yDI9Pmxn2JGsAw5uBLBVD
	wILQNc9sY/IhNkyAghOI0EnRH3tfsa9ONw8Phs7v+pcPOlPdls7sVmFDGIZngmGIuqoZGq
	9mJJ61rpk4G5QipxQWYCTwqe61p4VY6bB3b0XVxGmbqImj1GH3Dxro59GrIS2g==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id K1N_3VHGu26x; Wed, 30 Dec 2026 21:03:34 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:03:32 +0100 (CET)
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
Subject: [PATCH 3/5] mfd: simple-mfd-i2c: Add Hasivo switch management MCU
Date: Wed, 30 Dec 2026 21:03:06 +0100
Message-ID: <20261230200308.1903379-4-github@szelinsky.de>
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

The management MCU on Hasivo switches is a plain I2C device with 8-bit
registers. It needs no special setup, so the simple MFD I2C driver is
enough.

Add MFD_HASIVO_MGMT_MCU, which selects the simple MFD I2C driver, so
that the watchdog and hwmon drivers can depend on it. Add cells for the
watchdog and for the temperature and fan sensors. Their drivers follow
in this series.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/mfd/Kconfig          | 12 ++++++++++++
 drivers/mfd/simple-mfd-i2c.c | 11 +++++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 86174dcacbb3..1e865343e99a 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1517,6 +1517,18 @@ config MFD_SIMPLE_MFD_I2C
 	  sub-devices represented by child nodes in Device Tree will be
 	  subsequently registered.
 
+config MFD_HASIVO_MGMT_MCU
+	tristate "Hasivo switch management MCU"
+	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	depends on I2C
+	select MFD_SIMPLE_MFD_I2C
+	help
+	  Support for the management MCU found on many Hasivo Ethernet
+	  switches. The MCU is a board watchdog and also reads the board
+	  temperatures and drives the fan. This option only adds the core
+	  support through the simple MFD I2C driver. Enable the watchdog
+	  and hwmon drivers to use these functions.
+
 config MFD_SL28CPLD
 	tristate "Kontron sl28cpld Board Management Controller"
 	depends on I2C
diff --git a/drivers/mfd/simple-mfd-i2c.c b/drivers/mfd/simple-mfd-i2c.c
index 0c9162034899..bb605eaf297a 100644
--- a/drivers/mfd/simple-mfd-i2c.c
+++ b/drivers/mfd/simple-mfd-i2c.c
@@ -67,6 +67,16 @@ static int simple_mfd_i2c_probe(struct i2c_client *i2c)
 	return ret;
 }
 
+static const struct mfd_cell hasivo_mgmt_mcu_cells[] = {
+	{ .name = "hasivo-mcu-wdt", },
+	{ .name = "hasivo-mcu-hwmon", },
+};
+
+static const struct simple_mfd_data hasivo_mgmt_mcu = {
+	.mfd_cell = hasivo_mgmt_mcu_cells,
+	.mfd_cell_size = ARRAY_SIZE(hasivo_mgmt_mcu_cells),
+};
+
 static const struct mfd_cell max5970_cells[] = {
 	{ .name = "max5970-regulator", },
 	{ .name = "max5970-iio", },
@@ -110,6 +120,7 @@ static const struct of_device_id simple_mfd_i2c_of_match[] = {
 	{ .compatible = "fsl,ls1028aqds-fpga" },
 	{ .compatible = "fsl,lx2160aqds-fpga" },
 	{ .compatible = "fsl,lx2160ardb-fpga" },
+	{ .compatible = "hasivo,s1300wp-8xgt-4s-plus-mcu", .data = &hasivo_mgmt_mcu },
 	{ .compatible = "kontron,sl28cpld" },
 	{ .compatible = "maxim,max5970", .data = &maxim_max5970 },
 	{ .compatible = "maxim,max5978", .data = &maxim_max5970 },
-- 
2.43.0

