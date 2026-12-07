Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634702;
	b=lYz1bIQPHXKWb35x8yprpZKYv15Ih6MRibIFcnSgyDcCAhE5leoUgh/H2IcQdsbGJob/
	 5D2Ux3jn+fpR2giJnV22HaablrODldFgC+6AEm3El5kyOarZBLptTNzg89ZFDwoP6OqI/
	 NvsKdL3kFCp7MEzHN4HjCg8yOvgHgZNhRpwDNzLMthRBH9H4KWwGpJw8qDIq1O93lgQfH
	 UHlV2RG3aqw3egUcYQ0KEgXZrde4EE99f9Ih2nSbjkd38Ql0n5EcD37uytCDvF+wMQOEd
	 x0FFBKXgAvf6+PIJgkev0RUvfCt34XBr1Fz7x9ZL0CvYgsybFU0GSqsK7ZBsA8GBrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634702;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GBV3W/KPyGZ4fZ7U7vWZMKOO5yNwNnz1olMlLfUDu9Q=;
	b=AIWeMWrafexSXp5TZGBz766ZRd8c9CgH5yzjzacIpnSvrcP5hxd+1Q94mwRqvoSfKqPJ
	 qeWTysHspXZlURryZh49pYvdQ9ICgTBuGLG2ERrDT2Uexvm4/UxinsFZS3W+p0KugZWJ+
	 Kaua6isctOR7bc96TJxVmQg/3HfEbXjfPX3673InXQZE9eoN/bP8NKlmBITNh6EMZ9N4Y
	 ZGYraHdNVySaAK4pj1K5U8K7EW5h40Ryt5Ls4QMRivX/8Om/uL6PeSAEBzSHDfMv2kRDj
	 d7z9tghQ+WnTAMXlpLvGtRHOdt03QpyEn9PYhqQSkQDH42RoHRke1lUa/uCJvWjJk9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XedO5o4x;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7A0606A321
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 09:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7A0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XedO5o4x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=GBV3W/KPyGZ4fZ7U7vWZMKOO5yNwNnz1olMlLfUDu9Q=; b=XedO5o
	4xZqWyE1r7JBdMf6Hi36uYoM6GRSGGUv5CbddAQ2RFd/nW/wJHjSWPbAcCEH6Ufa
	exYEl4y2oFuWbIhSmXZ1yA/r9gOHEWeXAToMd6+bxKvY0BWPacs3TNXAcvtbK0HB
	uj4KEy36b+hHvd5TOyLAtUj4S6SCVLqoQ4gIHDXwjJGhRnb6hPo4ODUngZhOo2ek
	pZSPn3cW31h5AZfiDmrhlfO7WMsopS01Xx11+HJzSK6MvD2nThVWEPL+tD/VgWsA
	mnQguDAHikFwbMlapAsdAQPIfWsLPk0utUDCxnjrr00LD6YN886P/BcBQR3nA9ef
	HFm5r95uZs/3lBog==
Received: (qmail 1820614 invoked from network); 7 Dec 2026 10:11:38 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 7 Dec 2026 10:11:38 +0100
X-UD-Smtp-Session: l3s3148p1@nJb4nAdilt8ujns0
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 2/2] watchdog: renesas_wdt: Add R-Car Gen5 support
Date: Mon,  7 Dec 2026 10:11:29 +0100
Message-ID: <20261207091127.6862-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
References: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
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

Add the compatible string for the R-Car Gen5 family. No further driver
changes are needed.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
Changes since v1:
* added tags (Thanks, Geert!)
* added commit msg

 drivers/watchdog/renesas_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/renesas_wdt.c b/drivers/watchdog/renesas_wdt.c
index d9760f2a3b23..d88ffdeda0c7 100644
--- a/drivers/watchdog/renesas_wdt.c
+++ b/drivers/watchdog/renesas_wdt.c
@@ -327,6 +327,7 @@ static const struct of_device_id rwdt_ids[] = {
 	{ .compatible = "renesas,rcar-gen2-wdt", },
 	{ .compatible = "renesas,rcar-gen3-wdt", },
 	{ .compatible = "renesas,rcar-gen4-wdt", },
+	{ .compatible = "renesas,rcar-gen5-wdt", },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, rwdt_ids);
-- 
2.53.0

