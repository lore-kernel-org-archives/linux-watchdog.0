Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969957;
	b=XYe8mlOXdNeUA1jLpi513bbIbYvuPK5i/dSDRNbdr7dNNHPNGjaaDuIXoDkcjhSI4tX0
	 35gb9l0KpzbS/FH/umOCn4uJ4t3Vz/AloSFlqriNh39QZbiynUaiOOQHorNyZ2XPF8q91
	 ubxZ04rBaEFd0Ea6eqA/rQw3HJaEHgwwXXEOGE8Pa8vhCooFB0h7hqYbqpwqFz8fnA/W8
	 JMt0NdiCUv9ZEug/vCJOISzfeJiPs+HtI5zHfP8+Bg9hZxcZz3bMzTVBDAS00GiP1gGEg
	 4MwOoW76wCb/ce3po+yPoyoj2WJEtPo9dXeOquEqTyErEz4sG0+SUgXLdoM+jIY1DgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S6Iuy5HLrc0n3cp7UwGp6JPcinbI+yfr3WCq664GArY=;
	b=RTb/gVAmx7+RfgjaFofmbyDhOm+DzhlXjN/y5JULaD8GvHPjJh3ms5+2DXmtfPHoVhah
	 DL8/9myZEjSISIY+7/9uhjG6hlR9r/+ScFBxfSq2q63E9QiI/aczsFpw5CQADp/TbHX24
	 IKbiMkEqz92z49hirz1WZQuZFWi1i6vLRA7EjL3riWfWRbqjYEOOBV9zHYodW4fYwlp5N
	 KMWUKSgLJ54uHF+UrSjOH6mI69Rh5RkllN2VWMBN/5fFU/M/OIgnguzwbnAZuDXrCldgf
	 6aDMKvyZJv+zd4C/MpAAv9GlIqNOl5594uY8iNERt+8rqZ13Rodaj9H29D4Zdnr4gMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EG8XevJJ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857B0606A697
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857B0606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EG8XevJJ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso688849eec.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 22:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969954; x=1797574754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6Iuy5HLrc0n3cp7UwGp6JPcinbI+yfr3WCq664GArY=;
        b=EG8XevJJabcTcNwiHReAsaQ3ofpjifMwMQ9FfTnldbj4kvTruIoxoe2B0IFsRQDnWM
         0t1CRIyag87XLD6StcTzDotywbkVpedtE5ROWDDwRarTkItLQ0TKGF/yjt2VK6LhC29T
         tZ9eDT1KHhOo21vJm0bvY8RNAXZ9k2Gj0Cbni5W98Jrd8nOEWc569AhAmwLUp1aPueA+
         Ham9Dd2jEA5+J9CtMOd2clvZvCMNTL7yV2seqBskg75LDP+8Y9k5nTrhdwLYE9uvaBdS
         ybHGqo+U079TZK7LlnY9pzurLvsDnzctb2fMDjmL0RYCL9aC2g7WCUWwUBUL2ShlFH/4
         teuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969954; x=1797574754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S6Iuy5HLrc0n3cp7UwGp6JPcinbI+yfr3WCq664GArY=;
        b=K67VFTrURw1Ny2OtEL6jR9tTS4pCk4favAevE4BabU7ZU29OBHZI6nNfgIEuvsD3ZA
         WTjcj8VeF0gBaazyICFkht3GnD/EPQF/OU65t7OZG9c6l0AJE4+opwIkd1L3DsNiBEAD
         W396mf5MYs75vCxgJgNK/DNwkswrJWUe9n5QFsxS5e2bsj1JEn49OtjD3zFddyTDuiEF
         vMYgPYcDoNzJFs5e7fyE3mz+63TXpq4lWgDe1Lkyfude4LSM8rzJ0JZ3FLQ+DgBx1RjL
         naRLyYphRTRufzoflrpsmMuyC4o6EvMvmWKFULBhBslQhHyBkuy4shOwvyrpl8/ra0al
         CoZg==
X-Forwarded-Encrypted: i=1; AL+hErEr5Xea8KXpVyDToGWIhHsxcR+ccFHtCJ3QORutc4MVonpmPP9XbybCVBi15bD2d+rQNUaeQvFRlH0jPSjLkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXXMMAcWnwoT3r359bLfo1hm0a8N2bLnNQ8hJZAXotSNlWfb+q
	hSgyOcytgz0qGVovgr2AZfy9PYOkSGJHtzpjFMeKYIDs8Mj2F0uhZSy7lytUTQ==
X-Gm-Gg: AZFdTZckqU3n+z/DXyx3lpLvYiRTg2ACSEm1k5UVJ9adBq/aNGlrgZAna99rzVkSkgQ
	5hinbzLxvqwmU4gPEU0t/kEAnE48uvuX39MHq3FiuIGFbuQdJ56pNrENd9HnIuFH1UsRPtIr0ji
	sL2fVsOy1b0ir9EQiir54V4R/PV4AqevtCI31jKh3lVs/Gfn7NSouJ8wkGiRHWf/2nwT6aNRElE
	VYM+dAXl8t8DGu5Vts29EcGRSvqficeyHdTJNLNPM5x5GMryoU2XOul3yrTZ0KGJxjpbWVlKzDk
	USsmDhkarM17zvzyIeatv3FPMXlrj3hQ2lc5llkxf7EoBNlMg3A2Gdbl539LXPsl4c+ymYDzImY
	bhJ3WnDWgZG9lZ8WiMAdr7P4uFFfpQaTT5Xp3XhFN1DLJcPRX3vZ4KIs9YhJfawurTv8vJWLgFv
	Sqh93gimRL9dOTgWlVMP5sxoaG5adJE6LQ8Ix22M+Iq3s69vKRm5BrsU/wycXQ2JJKPs7lMylnM
	zggOKLciWFaJKZqFBNXpxoRHELcpsPObPV1GcTiDQRGvLJBfaJr86PyF4vgpCeXNueoNCgy5LCT
	59aQdcUKpMzqmst1l1rYbO2IH7mcxh56/3hrPvUHkQu93/lPIKSr+6fKqxM1/IL2jVDKIEPwnhR
	KFb+z1A+yNt+BImHEkVWEies51OEMWTxj7d/lvNW0FFiATnf6wDkeL6cZsAwJWqcjFdk11iRJLk
	eWFRK2skrrxFnP7QlrJ+Uhgm/ebRPhWDxyhLc48NsnFy2JfpPDwRE5+hYWltg=
X-Received: by 2002:a05:7300:b905:b0:369:5583:bf4c with SMTP id 5a478bee46e88-389e366c7f5mr1634246eec.28.1796969953656;
        Thu, 10 Dec 2026 22:19:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460535sm2430328eec.1.2026.12.10.22.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:19:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v1 4/5] watchdog: orion: Use device_get_match_data()
Date: Thu, 10 Dec 2026 22:18:35 -0800
Message-ID: <20261211061836.888341-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211061836.888341-1-rosenp@gmail.com>
References: <20261211061836.888341-1-rosenp@gmail.com>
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

Use device_get_match_data() to fetch the per-compatible data instead of
open-coding an of_match_device() lookup, and replace the of_device.h
include with property.h.

Also drop the fallback to the first match table entry. It was meant for
the Orion5x and Dove board files that registered a plain "orion_wdt"
platform device, but such a device has not probed since
commit 92d4fc1a1f56 ("watchdog: orion: Introduce a SoC-specific RSTOUT
mapping") made orion_wdt_get_regs() pick the RSTOUT mapping by
compatible, which returns -ENODEV for a device without an OF node. The
last of those board files went away in commit cfaa75f0c08f ("ARM:
orion/dove/mv78xx0: remove all board files"), so the driver only binds
through its OF match table, and every entry of it carries data.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 5aace40c1cb3..2c5b0e15a242 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -21,7 +21,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/of.h>
-#include <linux/of_device.h>
+#include <linux/property.h>
 #include <linux/stringify.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
@@ -595,7 +595,6 @@ static int orion_wdt_get_regs(struct platform_device *pdev,
 static int orion_wdt_probe(struct platform_device *pdev)
 {
 	struct orion_watchdog *dev;
-	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
 	int ret, irq;
 
@@ -603,15 +602,10 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	if (!dev)
 		return -ENOMEM;
 
-	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
-	if (!match)
-		/* Default legacy match */
-		match = &orion_wdt_of_match_table[0];
-
 	dev->wdt.info = &orion_wdt_info;
 	dev->wdt.ops = &orion_wdt_ops;
 	dev->wdt.min_timeout = 1;
-	dev->data = match->data;
+	dev->data = device_get_match_data(&pdev->dev);
 
 	ret = orion_wdt_get_regs(pdev, dev);
 	if (ret)
-- 
2.56.1

