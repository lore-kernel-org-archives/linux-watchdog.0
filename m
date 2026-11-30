Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045974;
	b=Nslg1f1xPDnHj+SEpMUVBYRyqd0DcFsrurgGntZDp03aDT/GY1XpkSZiV27JiaI2CIcL
	 H83yiLmK9Hm1SngRsvT2uSltdiuVWKvnEB+wki80QepQ5/9yun9z+phWayO74NbB6y2f6
	 WpFLvZFrccBpIzcIR3r/5RN7rMonGyBWlGn2O6u4Ra4fPSGOjlKmViNV+9+apm4jg9XJ+
	 runLY0Z8K48ukVBqrzG3Ku+TgiRtVdwXqX6FKtKXe6dBOeRzucA9Zi5cWXmJMnEXx/7Sv
	 ln7hp+JNSk7tB1Y6k+T4L77nFm2S8ovx5XDp5NKD3ASkqn9itzF2+94nwyaKVldaAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045974;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3uSC37T/0STS2xUa/f7iEVCucXgwNAjvRL/TkFfUGNk=;
	b=bkxvbZzoqS1cR5KTFC9Tf6hDD2rL8YlfsZQ+mdFnGb19HjNLPiif0nraA5VFuIQ5BKaI
	 QJ/NcwtzgYCA59xD2maYz3bPaGAplGgFme1lRjzvY/6vd7wEL5ZuTehNBmNYBlVEvVIM3
	 KzUFDM876ED3VXabVQcv8cVmSkUP0wzsJhAoHGSnH002euL7ERAkiN3LJlIGjGzmilFbv
	 kVWKUDyvGd7riPzWx8ABr/YdfZUCm2lxe8HeTa3Pnz//1pX5hvr828W3TJL5zcE56DLyn
	 FtpajTqLUjrwh0Vo4Tu494WqQuezVUg/A6j83rRH2ugxPvVSzeSQzxEZHOemv+ffx8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=J3Oi4myz;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6A8606A31C;
	Mon, 30 Nov 2026 13:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E6A8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=J3Oi4myz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3u
	SC37T/0STS2xUa/f7iEVCucXgwNAjvRL/TkFfUGNk=; b=J3Oi4myzstNpJQU1El
	fi/1n8xpNtcKuOPKRCaOzZULl7D+tSXatdouZJe4uYZEd55UjRCW0YDlKP0SxuOd
	IFTtS3pFbZDU1PguOOX3Jbb2DT6AnEaFJlz48ZPtmk7DY9kcEk+ctzOetFPIZAuB
	bhhVaYCV3K+4S8/WwZYGTXkcw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgA36glvfA1rETcpIg--.36820S3;
	Mon, 30 Nov 2026 21:38:56 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	wim@linux-watchdog.org,
	linux@roeck-us.net,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH 1/2] rtc: m41t93: select REGMAP_SPI
Date: Mon, 30 Nov 2026 21:38:52 +0800
Message-ID: <20261130133853.87210-2-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130133853.87210-1-hppiscas@163.com>
References: <20261130133853.87210-1-hppiscas@163.com>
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
X-CM-TRANSID:PSgvCgA36glvfA1rETcpIg--.36820S3
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr13uF4rJw4xWryDWFW3Wrg_yoWDCFcEka
	yvqr1xAanI9rWqkr12vF4xZF92y3Wkury7Aw4aqFn3Z347ZFnag3909FyvvrnrG3y7XF9a
	qryvv34rWr17JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_Apn7UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RBZImsNfHDWNgAA3M

rtc-m41t93.c initializes an SPI regmap using devm_regmap_init_spi(),
but RTC_DRV_M41T93 does not select REGMAP_SPI. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_SPI so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: d86e8682593c ("rtc: m41t93: migrate to regmap api for register access")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/rtc/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec923..8f9e59a 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -816,6 +816,7 @@ if SPI_MASTER
 
 config RTC_DRV_M41T93
 	tristate "ST M41T93"
+	select REGMAP_SPI
 	help
 	  If you say yes here you will get support for the
 	  ST M41T93 SPI RTC chip.

