Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372410;
	b=XJbc8ILzHiGQuVEw7QO8u6r5UhcSY9V7TFVgJjQv7lpCDQe5IhxAl1lmAC3N3QnlfxXy
	 0L+k+ma5pwBsZD2KF4jxaAPn6ahn2OV59ZEiqsGCHNIP35bbm39okpvyWLhdP1SZ1U7A7
	 7jYEPiX5QtKrUhbzEubMOpl7z2C/Af4/r763FuGXav/KTNSVa3uKxBrVlkHmmSewJSFq9
	 EeWseQ0ctK0Zkyp4Ivr0vV7QDEps0Qs+2QfSDBORrXIxhukw+J5eYAXiyBx/kBCB9xvb1
	 CQUP460KGJzD/pTN0P/A3J6Fkkl3f42g2/REYbb9qzUBwBgjheQsmcyv0TppJKInWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372410;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QCOczIPA4JOGFhThlaW7wYEXjgff0F5PCXcV9joo2Qc=;
	b=Izw8U5/KNLyoC3g4Cv46SThVpkISmlCMxb4O2KjBsasqbXj/L3KS0e7UM9D2ggiPmXzR
	 5BNf+Hg/EqGX/yKaRfOvVMs66Z553GneBALLqu78N8n9F+eYW2ndT72O0MbFohE3wVjQr
	 m3eCto3qEa0s5lMvHzv2/7MtlhtPPxu5hbmvAhhlUmiyqnr/vMc3G5LJCQbVyhm0Ob47h
	 rynPT0ede5C8XhiotwLHy4Q5ruiLLRVPqRuWUdGlGEI0JkV7fsynfW+BnkKRUPQc8i5lr
	 o72zvIa7rwIO4uz4BgNz8Dw2yHR1/ikfyZhwZjOXuzZhqoAA6sI10Et0Q9asQGtxI+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LC3Cli2O;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D083B606A336
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 08:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D083B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LC3Cli2O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=QCOczIPA4JOGFhThlaW7wYEXjgff0F5PCXcV9joo2Qc=; b=LC3Cli
	2OVf5KIxqTx5pKN6yqLzEJx/j0Vu01jVrAyhFIGVwMPpX5G6PaD0wTgP9yseNOLZ
	K129W6k0pAt6lXxi1k9wtQIfrxpFmb2ptTBrPP7m4PrCruldk0HXQgZNGCvQ0gCs
	kR5q1OLgjHrmlBkqucog6t0mKK2k2hVIqX//5vMXvsJZ2031JnIhLgxNKDS9SBWA
	uTTVieWGeHhL2DeomvPxUfIPf68ISskfsjPzoesK2KbZFgcUVsUaAWDdqjcu+KjW
	nceonikVXKi0N11FgQcsv7cKthVQqmiKD3DZ2NITPO3UVeWrjWOgG9fHfpWjeIQK
	4lWfU1po1jSSjJmA==
Received: (qmail 622782 invoked from network); 4 Dec 2026 09:20:06 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 4 Dec 2026 09:20:06 +0100
X-UD-Smtp-Session: l3s3148p1@FWwii8phrrIujnsU
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 2/2] watchdog: renesas: add support for R-Car Gen5 SoCs
Date: Fri,  4 Dec 2026 09:19:51 +0100
Message-ID: <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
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

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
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

