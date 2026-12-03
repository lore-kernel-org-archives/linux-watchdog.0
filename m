Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319068;
	b=kFtUGEyDCUty5BXOSaZ+5rSc62lwkvR58EmkbUkOBwcsTl0Zt7Ook6hAZLpk2YMmYLB7
	 66SgJC5wGEJTdJzTtukg4C1jh8QA6okX5Iq6TjNpPonukCmyq2HJ2m7T90skAPQbsSOJY
	 YqvzDOrL6KgSqQuSc3q/Xk/Nh/pV70LnNH8G+QLyWybfj2aiye5OBiLfjmW1eLjsFWWdW
	 eDUssoMnYuEGoJGqJLpvfVjID3FFCT2D2/gdUfN7yRvISDf9++I41Iwb1Skea2V9pspri
	 DAHqX8XBmX5vGGKTYDAfCnuLZ934A56cjztnsHAQaXjn6FWq/HsMs5kgZZ8StJ21IoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gvVNka/tCXVPNAbTSDE3djE9X4kYO0PWg5pnBXGvUGs=;
	b=NlpMexYMryntCBn917+vS3vYbhCPPvVg/y/S6VGsdazmWwJwi/vyFh0tim+WnLJ4fB97
	 uoyJxPkcm1HwDB8qcn7q5fgvvvq5VdLuii7kID+CIRjk6jKxFj+jsaGMRBLbOIlCegSCb
	 5EAz/sSHJG3+CMa7uYsqKLu2Ol1xpAmZcyZdE1Ho63m4InX7qZEWajTkfIW2kccoi9VFE
	 ter+siw725ssbDU/EAiLgXs4Hgm2Vxt9l95Y9rvpRwdGOLQdvnA+frFP+i6rc477YVBEg
	 WSBmx9x8TTbL+mvLxhYRyuF3vtexCW2nRZFnSPQTe19kGwyFe9W/8hdu6fiwt1fSeOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/ahsPLR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A4F606A32D;
	Thu,  3 Dec 2026 17:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/ahsPLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA6F1F00893;
	Thu,  3 Dec 2026 17:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319068;
	bh=gvVNka/tCXVPNAbTSDE3djE9X4kYO0PWg5pnBXGvUGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R/ahsPLRSR1xz4RJVkR4MCOqWdQgioijtqGyR9uyHqtNgbsP++HItX5hP84HSmAGr
	 2CxMJTOsNVQC7wwZDk9Rhg/PpZcl8MW+5aIWCnJwRJK2xpZ1w1T+aoznlm9NXcQUEo
	 KOWnZu8Ux0+72fvLOPp60/8Mv6i73ZOFsScC1XWIL+MZeP0cH3krgN3RvID2gti5MY
	 20DwTC1Jk1LwgU3K9MBXT2vY2V9IJX4hBKDK1QIsuqKE1qRvkVR3IRKDu1vxIV28Jk
	 JP1tOrr+rccoN6wR/r5jIxhvJGCJJSMj1kY/0HZSdjzI0dAwN19MjmnRf7N80AXBt7
	 fGlxmaMRj+VZA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	openbmc@lists.ozlabs.org,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] watchdog: npcm: Enable clock before checking running state in probe
Date: Thu,  3 Dec 2026 17:30:06 +0000
Message-ID: <20261203173039.1142495-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203173039.1142495-1-lee@kernel.org>
References: <20261203173039.1142495-1-lee@kernel.org>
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

npcm_wdt_probe() obtains the watchdog clock via
devm_clk_get_optional_prepared() and immediately calls
npcm_is_running(), reading the watchdog register before clk_enable() has
been invoked.  On platforms with a gated peripheral clock, this causes
an unclocked MMIO access during probe.

Enable the clock before calling npcm_is_running(), start the watchdog
via __npcm_wdt_start() if it is already running (disabling the clock
otherwise), and disable the clock on subsequent probe error paths if it
was left enabled.

Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
Closes: https://sashiko.dev/#/bug/linux-119dbba3-5231-4944-9d7e-e954378626c9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/watchdog/npcm_wdt.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/npcm_wdt.c b/drivers/watchdog/npcm_wdt.c
index df7f66e77965..7a05673da4fc 100644
--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -448,24 +448,35 @@ static int npcm_wdt_probe(struct platform_device *pdev)
 
 	npcm_get_reset_status(wdt, dev, data, start);
 
+	ret = clk_enable(wdt->clk);
+	if (ret)
+		return ret;
+
 	if (npcm_is_running(&wdt->wdd)) {
 		/* Restart with the default or device-tree specified timeout */
-		npcm_wdt_start(&wdt->wdd);
+		__npcm_wdt_start(&wdt->wdd);
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
+	} else {
+		clk_disable(wdt->clk);
 	}
 
 	ret = devm_request_irq(dev, irq, npcm_wdt_interrupt, 0, "watchdog",
 			       wdt);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	dev_info(dev, "NPCM watchdog driver enabled\n");
 
 	return 0;
+
+err_disable_clk:
+	if (watchdog_hw_running(&wdt->wdd))
+		clk_disable(wdt->clk);
+	return ret;
 }
 
 #ifdef CONFIG_OF
-- 
2.56.1.911.g883d8bcb20-goog

