Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661012;
	b=rM3I5FzbskPBAf/TKWflHSmp4r0L21OxK9cOwYwI4kSytyxo4BQ0ff2WY1uxq1ltezpV
	 qbUqCukmmVhWWamUMu8hs8xh/G14HeCUP5NvRQZXX1zjHXyemO8UDfKVFlwnPNdvJCRw/
	 yHvN4yqjCbCr66NvFboA08Qcc9QAZuK7CsZVAINCRCcK3RZs1mRuQ/nM3hrLIIegdYwX1
	 fIFZId1BeBo3B/1rKI7W/5Dx19c9j7CbISep0JUy6BzjggMHGlg9Ik6/qVzmBPlxBnyLx
	 qTWu67gkJee8pJRfPN1+1TTK2ka3156wNEkut7PK5HZhGePfZV/ZlXy9VdEgSM4aK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PloVCtjMi6ron4nZmSUalQ0BSZ19wQpqQzH+wN7mZRU=;
	b=xNExd1swvXZX1zzW/209jLSHaxs/SYUbjRtM2SelDocjwgrEa77/At/ZViyUiaBQ2xvQ
	 CCryv97mGy3+reNo+CSFZS+NQPyZEBdgFIdgvHYtnKWSiGtLvnE2z60f+izPUp7bNETO9
	 AD17lCV2NscQmbdEEB3uXgmvcghPj+YBnZlSxSGTX6FDd4aDtCknpO7Ki+oqz8PdDDUNi
	 7RVlzFM3HcpquVNz8N/0yShU8DZWseo9Xmi/PMAZBPB65o+xMWhSP/Cg/d+uwo4T4FQxK
	 2ucL5qIvI3MWprgg6Pnf3ZJaxYRmz/YKbnoMiQ2vsCsQSVW2QCgCDMMXY8g74+3dVDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SjU6XSIl;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDE0606A31F;
	Wed, 30 Dec 2026 20:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SjU6XSIl
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 45DB9E831F1;
	Wed, 30 Dec 2026 21:03:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661009;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PloVCtjMi6ron4nZmSUalQ0BSZ19wQpqQzH+wN7mZRU=;
	b=SjU6XSIlEu86puBnfFshC/pk9034kYA2ldf4fB+oi4XBYjZwmSkhZQ4fVblC3kTgahXoYT
	hDJ9WtSNoDA9gfdYdXMgjF4EHeMd9EflRtVZvyTIwPR6viTldNQgqKyMa32oXjS+97PRho
	jyYkw21T3HLW08MO6RLs/q1YSdo5XZMIWXKC2nlutGEYUyQtFlz4V6HA/dmuT0IMZTctbZ
	TISpuvujMXDz3et3X7xp63iBLB47o1o+QedVq++MUEJQq3+Z9Rp28OINJDYX53iaZ1p6a9
	k4iBtlNps0w4ZFgSRWC2lKNnN4+vRZNx8Vu1am88eymucTjLqxtH1/wZnSAhng==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id O3XN8bHmelSh; Wed, 30 Dec 2026 21:03:29 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:03:28 +0100 (CET)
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
Subject: [PATCH 0/5] Add the Hasivo switch management MCU
Date: Wed, 30 Dec 2026 21:03:03 +0100
Message-ID: <20261230200308.1903379-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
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

Many Hasivo Ethernet switches with a Realtek RTL930x or RTL931x SoC have
a small STCmicro STC8 microcontroller on the I2C bus. It runs Hasivo
firmware. The MCU resets the board unless the host pings it every few
seconds. It also reads the board temperatures and drives the fan.

OpenWrt supports these switches and has carried drivers for this MCU
since mid-2026. This series brings them upstream:

  1-2: the vendor prefix and the DT binding
  3:   an entry in simple-mfd-i2c with the watchdog and sensor cells
  4:   the watchdog driver
  5:   the hwmon driver for the temperatures and the fan

The PoE LEDs on these boards are driven by a second MCU at a different
address. I am sending its driver today as a separate RFC series, which
depends on this one.

Some points for review:

- The MCU is a generic STC8 part with Hasivo firmware, and it has no
  part number of its own. So each board gets its own compatible. I
  tested on the S1300WP-8XGT-4S+, so the other boards use its
  compatible as fallback. I am happy to use different names.

- Some boards, for example the F1100WP-4SX-4XGT, have a single MCU
  that is the watchdog and also drives the PoE LEDs. That is a third
  kind of device. Neither this series nor the PoE LED series covers
  it, and it can get its own compatible later.

- The binding has no child nodes, because the functions have no
  resources to describe.

- The MCU cannot report whether it is armed, and its reset time is set
  in the firmware and not known exactly. Patch 4 explains how the
  driver handles this.

- The fan can only be on or off, or left to the MCU. So the hwmon
  driver offers only the manual and automatic modes, and pwm1 is 0 or
  255.

The patches touch MFD, watchdog and hwmon, plus the DT bindings. If
the acks come in, it may be easiest for Lee to take all five through
the MFD tree.

Manuel Stocker co-developed the watchdog driver and found the 2 second
ping interval of the stock firmware. Bevan Weiss wrote the first
OpenWrt driver for the Hasivo MCUs, which this work started from.

Testing: tested on a Hasivo S1300WP-8XGT-4S+. The board keeps running
while user space pings the watchdog, a magic close disarms it, and the
board resets when the pings stop. The temperatures read correctly, and
the fan follows the manual and automatic modes. I also tested both
drivers in QEMU, with a fake I2C bus that logs every access. There the
watchdog sends the same commands as the OpenWrt driver and pings every
2 seconds. Unbinding the drivers disarms the watchdog and gives the fan
back to the MCU.

Carlo Szelinsky (5):
  dt-bindings: vendor-prefixes: Add Hasivo
  dt-bindings: mfd: Add Hasivo switch management MCU
  mfd: simple-mfd-i2c: Add Hasivo switch management MCU
  watchdog: Add Hasivo switch management MCU watchdog
  hwmon: Add driver for the Hasivo switch management MCU

 .../mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml  |  58 +++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 Documentation/hwmon/hasivo-mcu-hwmon.rst      |  55 +++
 Documentation/hwmon/index.rst                 |   1 +
 .../watchdog/watchdog-parameters.rst          |  12 +
 MAINTAINERS                                   |   8 +
 drivers/hwmon/Kconfig                         |  11 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/hasivo-mcu-hwmon.c              | 390 ++++++++++++++++++
 drivers/mfd/Kconfig                           |  12 +
 drivers/mfd/simple-mfd-i2c.c                  |  11 +
 drivers/watchdog/Kconfig                      |  19 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/hasivo_mcu_wdt.c             | 212 ++++++++++
 14 files changed, 793 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml
 create mode 100644 Documentation/hwmon/hasivo-mcu-hwmon.rst
 create mode 100644 drivers/hwmon/hasivo-mcu-hwmon.c
 create mode 100644 drivers/watchdog/hasivo_mcu_wdt.c


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

