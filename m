Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045973;
	b=Fa2j7Zx70uf+fQF+aSZoVMz92gGDD4T3c5K9+VyBC6IXWg/XWfdicRj9eP/dOI7IEZ/S
	 qYmI0R6IFvOEsbFWt5UipX0qWnAem1wcPH8Vx8BwP+rJ8Yu7nSC0Rgs1u7Ar5i9t3fy24
	 S2I1qTawvPjPY3F7HyF8T3xfL9J9+LxACgrgEXbSLoGn3o2NEFapLDdCoLn1jgyYYlhdO
	 ricQfUGWVR9X8UA0/73PsEHdSd1/hn8fLvg+GwJXOjpShlczR43v+0sqch6nzeV+CiFbf
	 YOTD5FjY0+sCm1vUb80u6sUayR+aAYfboCDrT09aEgyd+lzxQkefeajpFuDi+8LlF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045973;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EgpbDnMAIHUrT1Pvs/qybcXI11K7ctYEyTOxH9OyB9k=;
	b=1kdd/j6B7nZqL0EpuG7j+JS7T4ZcpCoRmZWROwCje52l+J73p93+a/syC5RK+azeVYJ2
	 hny1yFasC4Es0VCxSNCEVbw6fHjID6Df6bFTI1Nqf61BRaPtayM9z2kjdDm8olOg5Rqm7
	 2CSCyK4wvEZN6pU49Q2Z39JKoPR/9U0M2brUiRO+r8Rh9h0SjZrIDW+wqhaXuaKre012l
	 7B6biTtrXdqk5zGKTmcH7QKyJIYiYp/vsaqzXxu5H9Nx6UHqbTIHYtmPZ63TRR2Jzolk3
	 GVmRHuA/N5W26Y6Ywdg3CXBr4BbD4Ywsgud2QqIBowYC9L3y3Hx+d+bDJwpTlE9PFEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GEMLcv0e;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2607606A325;
	Mon, 30 Nov 2026 13:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2607606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GEMLcv0e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Eg
	pbDnMAIHUrT1Pvs/qybcXI11K7ctYEyTOxH9OyB9k=; b=GEMLcv0e+z7JlaGPZp
	jBx68tEGt3lHE4EwHtCW7Vbrv+LDsNOmh2PRHogxY6CvwtrsF8T4KKlA3sWHecKK
	RD6cypOlnP+STcxeAm8zvCC+yXf8YpdCWNu9fxHZiaXu+RV0UUFPdlsg5KgBs/GG
	LjdMFkhFTAlFlswPkhVu0l30g=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgA36glvfA1rETcpIg--.36820S4;
	Mon, 30 Nov 2026 21:38:56 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	wim@linux-watchdog.org,
	linux@roeck-us.net,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH 2/2] rtc: m41t93: select the watchdog core when enabled
Date: Mon, 30 Nov 2026 21:38:53 +0800
Message-ID: <20261130133853.87210-3-hppiscas@163.com>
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
X-CM-TRANSID:PSgvCgA36glvfA1rETcpIg--.36820S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7Jr1ftw1rWr43Aw18JrW8Zwb_yoW8JF1Upa
	n5C34UCrnFkF4rJFyDJay8Wa4fu3ZrZrW7Ar18Xw1a9as8Aa47Kw18tay3Ga4DXFZ7Jr12
	gF97GrZxWay7A37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUKsUUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RFZImsNfHHWRwAA39

The M41T93 driver compiles its watchdog data, operations and
registration under CONFIG_WATCHDOG. That top-level switch does not
ensure that WATCHDOG_CORE is linked at the level required by the RTC
driver. RTC_DRV_M41T93=y with WATCHDOG_CORE=m therefore leaves an
unresolved devm_watchdog_register_device() reference.

Select WATCHDOG_CORE when WATCHDOG is enabled. This preserves
watchdog registration when requested, rather than silently omitting
it from a built-in RTC driver. The DS1307, ABX80X and PCF2127 RTC
drivers already use the same conditional selection.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 15ec2ce19962 ("rtc: m41t93: Add watchdog support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/rtc/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 8f9e59a..bfbe7e4 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -817,6 +817,7 @@ if SPI_MASTER
 config RTC_DRV_M41T93
 	tristate "ST M41T93"
 	select REGMAP_SPI
+	select WATCHDOG_CORE if WATCHDOG
 	help
 	  If you say yes here you will get support for the
 	  ST M41T93 SPI RTC chip.

