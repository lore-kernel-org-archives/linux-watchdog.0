Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045968;
	b=4fN17Ay0oO7+h5xLYIP3y+sQ8QuS6PTDZFyAYXJ0B97FVaY6GnKK9plCMSqa2Yod5vUR
	 QkfMVDM2Nj2yq7ndvipHGCPUsK9mbnyEflaWcr9QhqbpKV1qfYMeU5jt+4W/wefvupSUt
	 UQKaLgUArFUlT8O8YFsrMPLzdJGlxc5BD2sDpuuMcxfLxrMuzMv0TWa8637X6U9wCPuW9
	 Y1Yl2DxmOFl67Jf0Ut8uRaftUFZKoaraK+4sqRNhqcI0X/wKR0pwLPGOdXFAnixi0xHPf
	 mqPaTvO1rJKn9SOWCF/pLuW5R563Pys9+Ld3Kv7yJ3Vnx2zvtxrZqbC95griwndqXVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045968;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1DJVVwQrWtTPQsPc9yUH04MAA0eFv9cd+dw3h1Z7myk=;
	b=NdRB2sUT6G/hoKTaEEMukYskXsiexHgtvIKp+JSvxwyQT0lRhjLmWAMmaXIfG16orThd
	 OlSiJ+p+Iz6L1eCru/YQtkFVaFrZvcAmMS/0fu9k+Ukss1lfZwsqhbqW5v15z0ASC8g7I
	 uynz9Nfj9/NLMdRYsVCR35BzgUj8zK/0LMOT+XeXcmmmDrKyrSmNzQ8mNsdB6OFS6vUFQ
	 yVzrGGLEV0JWpVW9p58fYNELvsmDhk7BEJ/sMmnQNNS3k62j7btl/EOOIssU3MOBEOfXd
	 miQPtsaJufuq09PHqm4c3z9ccgVTkLii+YMZ1GDz5J0kG3//uzFM2aDKKZv83Qq5XrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TaoJbwpt;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DD1606A31C;
	Mon, 30 Nov 2026 13:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DD1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TaoJbwpt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1D
	JVVwQrWtTPQsPc9yUH04MAA0eFv9cd+dw3h1Z7myk=; b=TaoJbwptmIxyJF7nbx
	8ps0ASCTP9Tfhf7cmyLtigAIufGOaj5fpJ/LkmrxMAFFj15fA/BW34nbR6nQ84Bd
	xNaK5lTOIluiiCl4knFqL2O7BJ44+r1XiefDlHiz9hzy+0WZsvEKTB/vNRstG8PV
	G1/OLjCaZ/mzZaAepJChdN8WM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgA36glvfA1rETcpIg--.36820S2;
	Mon, 30 Nov 2026 21:38:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	wim@linux-watchdog.org,
	linux@roeck-us.net,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH 0/2] rtc: m41t93: fix missing subsystem dependencies
Date: Mon, 30 Nov 2026 21:38:51 +0800
Message-ID: <20261130133853.87210-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PSgvCgA36glvfA1rETcpIg--.36820S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrGry7Ww4UXFWrKrWkAr45Awb_yoWxArc_Cr
	4vvr4UJa1UuFZrC3Wavr45ZFs3Wr1ruFWUXw1YgFnYv3s7XFs29rsYkFZa9w1UGa1UCF1Y
	vrn5ua1xuF4xKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRCYLk7UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hBZImsNfHCj6AAA3k

The M41T93 driver creates an SPI regmap and, when WATCHDOG is enabled,
registers with the watchdog core. Neither provider is selected by the RTC
configuration.

Select the SPI backend first, then select the watchdog core conditionally
without silently disabling the watchdog functionality.

The issues were found by our static-analysis tool and manually reviewed.

AI assistance: gpt 5 (patch preparation and review).

Pengpeng Hou (2):
  rtc: m41t93: select REGMAP_SPI
  rtc: m41t93: select the watchdog core when enabled

 drivers/rtc/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

