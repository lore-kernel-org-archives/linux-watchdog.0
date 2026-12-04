Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406786;
	b=QA6L5w+MKKDQoBQ683HW2tYnjBtHRJecn/pFoJ2/d8tGAQCbYKdN4T/gqWmJAA3BHPLZ
	 eltOgmmnq5Ih1Gu5aXtzzG1VKvkv+dYZrtwRWihVHxi+zGNh9+JZM75ElqQvMy1uVjMQE
	 FW7BjM0e48ScGyiD0Z3w7YQAEAxuhXZp12maGpv6YhXiDr2LuMCGtydEZNOlQ3zDeSNgm
	 Key45SeTc6e8nV3L0iBzGUg4WU3z60Ao35g9eRu8z5tuReHIT8n2ES9+x6QBwCWZWnoDn
	 ozy1Tt7ETSBV2qW29q1p4AXhMg+iEq3i0jJb63ZgvuK134N5sTTakNs1D98L2eXbfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406786;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=rK8tGr7AzJYaFxuW5YxrS1hkWRNSWX+wGTJdp0qs1Kk=;
	b=tYMlp4eFz/kunaPZrIBuTSCUEALNevqEEGywBXGPnxWsGBBPHBKe3bwssbsIjbQbx1Vc
	 WDA6xJ7RL41cKvmqZWpoHfLZDBJHmA3cVoyG7wxCVJ9TGya7Kf/XRDZymDcCMwWS+vbB/
	 vcj5fMk4gq5A4Dn8kadMStcmCDKSbLz/sGafa+Ki9Ea8KwpN7L1lbjILm7fQlBvBVteYK
	 abgInXAIo1EYTutZmNUZRQAsOzh6VgAGZ11TU1yKG9EBbqg/+mVzuhJ4Rk8J5sUbzhdtW
	 k7CZRDa7xM9RWOKYcDgBkOvi0mEWxjT+Sbh+57UdIfIVuRsrnfvjSrGDYaMXsks5NKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=eIa3SdRe;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82708606A322;
	Fri,  4 Dec 2026 17:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82708606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=eIa3SdRe
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 307B34C5B82709;
	Fri, 04 Dec 2026 18:48:39 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
Date: Fri,  4 Dec 2026 18:48:11 +0100
Message-ID: <20261204174814.453359-3-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796406520; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=rK8tGr7AzJYaFxuW5YxrS1hkWRNSWX+wGTJdp0qs1Kk=; 
	b=eIa3SdReL5RomhBQ0RK/ANqYgzdTwvbTsamO+u+MxPG6NFirsUvqOaOd0Oui1QXVbh/HFC9p7Dr+
	d3yqK0nrYU/sdAWw2CV0vk3b/HkyjQqR9f6MqbKfHCUek829e9dXFRfx250D8xX7x+JGeDDbbHfoQB
	k41CcWp/iYh+fng0z/l42ZN+3VQVsb0zI32Jj92NxFO5y2wZN+BjugoFRlgS6KVhoQQt7GWJ03ZqK5
	ISApaenMs3q3NOlV+2v2Khk+NaDEi9lRB0X3765if4XeMAFykExILz7K+gGNl5TXZ4McC0rGtc31y0
	9nOKQWAw4smsZxyRmylYTdCFpGhcOLHQ==

The watchdog at 0x10060000 on the Exynos7885 is controlled through the
same PMU registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET
0x40c, RST_STAT 0x404), but with bit 24 instead of 23. The values come
from Samsung’s vendor kernel for the Galaxy Tab A 10.1 (2019), which
uses its "samsung,exynos8-wdt" variant for this SoC (mask and reset
status bit 24), and from that kernel’s log on the SM-T510:

    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  ffffffff, MASK_WDT_RESET reg val: ffffffff
    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  feffffff, MASK_WDT_RESET reg val: feffffff
    s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set false done, mask = 0

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
`s3c2410_wdt.tmr_atboot=1 s3c2410_wdt.tmr_margin=60`: the driver
probes, both PMU registers then read 0xfeffffff (bit 24 clear), and the
timer is petted through /dev/watchdog:

    s3c2410-wdt 10060000.watchdog: starting watchdog timer
    s3c2410-wdt 10060000.watchdog: watchdog active, reset enabled, irq disabled

After closing /dev/watchdog without the magic character ("watchdog did
not stop!"), the SoC resets 60 s later. In the next boot, RST_STAT reads
0x01000000 (bit 24), against 0x20000000 after a software reset.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.

 drivers/watchdog/s3c2410_wdt.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index ab04ae9374d25..67d4e55093b9b 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -259,6 +259,16 @@ static const struct s3c2410_wdt_variant drv_data_exynos7 = {
 		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
 };
 
+static const struct s3c2410_wdt_variant drv_data_exynos7885 = {
+	.disable_reg = EXYNOS5_WDT_DISABLE_REG_OFFSET,
+	.mask_reset_reg = EXYNOS5_WDT_MASK_RESET_REG_OFFSET,
+	.mask_bit = 24,
+	.rst_stat_reg = EXYNOS5_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 24,
+	.quirks = QUIRK_HAS_WTCLRINT_REG | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynos850_cl0 = {
 	.mask_reset_reg = EXYNOS850_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -420,6 +430,8 @@ static const struct of_device_id s3c2410_wdt_match[] = {
 	  .data = &drv_data_exynos5515 },
 	{ .compatible = "samsung,exynos7-wdt",
 	  .data = &drv_data_exynos7 },
+	{ .compatible = "samsung,exynos7885-wdt",
+	  .data = &drv_data_exynos7885 },
 	{ .compatible = "samsung,exynos850-wdt",
 	  .data = &drv_data_exynos850_cl0 },
 	{ .compatible = "samsung,exynos8855-wdt",
-- 
2.54.0

