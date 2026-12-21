Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847472;
	b=tLB971AZwCn6/cJ0Vhs2cceNCxKwqk9+LBKSrxMrMcjP0enl9pIZR1CyM86goo8fwhTt
	 KcXYEFrKsTutvSrRuO4N1AdO6JhTRqTMp9gDRMCtYHpPfT4xQTjK/vCw6Hgd6B+DW6+2V
	 3CrgK3vYxLpEnCrCmqhFjWDeRQ2hMpR5GwfydU2qXkzuEbQORQ6plW2nAizTj70iF9kjA
	 vmVB2DDfhq05hL+2A1V5dXPy99J/w+gZM+EhdmcpgHdnatHczfaaa8+XoH4x8uymJgQ6f
	 VD5RHMO0UVAp+pt3kImiIrqQ0PT7gi+SiQNDJvNAXm9o9XKRAKH2azxVQ0bEtuMMLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847472;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=szFv9Eg11TNX67NPS3TWM9borHSpq/VAuFMKFhTexIE=;
	b=J+GwobAtRRdHkrBaDdIV9z2gCQMqFvISe89MfYmgx+m3ML1drtopt1dasQRcE6g09CXF
	 FIyiX3tHWUytLzZl62evt+yhet/5wRXFhFsQCrgP3D1ZIztlOUdzICrD8uTNGS3OSvU01
	 NjkSzNdo5XcRx2N/738nIDWM+0hMhZY8v1lvv6P1x2Dn9uhfVvu8iET6svsPCxZF46gFN
	 B/93gWnnZ+1V+fe7ePNlqMr43v5OI/ZE3Lio23eT5e3vQFcwAt0qb9i0gCG4BIZhwO6dU
	 JNRaEuPQC7D0G1VbGgZxvWgPKE7MNxFIZB1ow8DAr+40wwDkGzMYkUab8ZLU33tuX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=T4jBckWB;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABEF606A339
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 10:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABEF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=T4jBckWB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=szFv9Eg11TNX67NPS3TWM9borHSpq/VAuFMKFhTexIE=; b=T4jBck
	WBjJv1aIuXBAcI08aR1R8YKXTlZECcvWVDIglzj5zCOxzdQ0bwgoHMWOrkPFTlFD
	sAWxcd2wqbmW98TQeyY39kRuzzWa1H3gtfaPqbY+C5CiManGy5hHu1b1TNer+NFq
	yuqlM62x2MLUF5zvD7inI0HVVR9WtEwr633t1zirkztI6w6dVsXs6YsgsdYpWcXH
	Av8vNu5HSgeYdjBjNthGO9CSoKQw8YNdlPdktfDbMrvji7SIrfH89zNlQwnsd0mQ
	7k4PZ5ufLOWl2uv3odsabFI/1D7Xy91PIgCwH1yPR6dYE4hv8JaGeKp3zWxJSoo8
	EHdu3GnobcYioExQ==
Received: (qmail 1348915 invoked from network); 21 Dec 2026 11:04:28 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 21 Dec 2026 11:04:28 +0100
X-UD-Smtp-Session: l3s3148p1@HIyy+yFj2OgujnsD
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 2/2] watchdog: renesas_wdt: Add R-Car Gen5 support
Date: Mon, 21 Dec 2026 11:04:25 +0100
Message-ID: <20261221100423.4268-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
References: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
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

