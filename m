Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974777;
	b=zWMW0b0IKvAeqN1/a5aaeMK+G0er+rX0AVaXNXs6dQeJTeNb3SnCnqmHixAENThd+XpQ
	 z+wHkqQaynYj/QbkgiqDABAmzXkXOdNfiw9Mj9iJe79XzcrR/OaI3QPMWfnZvCuHhFe3I
	 5jlscW/lYQOkWJfhNcJRk0YGZgRf1DwlUHEYOdvYpHCW7Zzrwl6nTbVhudems6IIqIu23
	 hyXu8s4+4BMPGTBavWRLg2sK/M75bFjAuoOlRB9LESDVjzeHhRw4cBpEA4lHUz4FKOpFs
	 gNUNmn+F8fq1xHxxMPZ7H+Yu5gkzK+UYUwRfI3tgKWalGOTgvG/3qVUiJ35drIT8LIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vflio5tLeHyYrn5nN2QzImsYEY0lCFmZ121CE4SklHw=;
	b=5bzg0fsMu00x4MphJg19GRcjHqyV3ZcA7vQD2b2vsQsG7A9NcghOEQqroMNpEcV/6p0i
	 SpyibbPBKb3w5Qtf4w0UomC7oKdwvYmrTuh0qc/u4urAsfu0NBSkvwhXbSguJ4DW7Zyuc
	 WGUZ5phLXeAFVC4ShxyUpJBW1oKV+fg4H2zuIbGeGvWPWNYtqIjw+mtnw1UpmCAukNIGX
	 gsixPuWbWFG2x7+Cg+n3URBoaEPbRd112LmoyYEK4gVAes0q3NXxB+RC9Ylxwfn244Mct
	 TtF6YmJeFemm+9ijD4evV0SUj59kCVqdjqs982l239o4NAHxr6s/6389VMgAxE21LWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="veVeT/8O";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B939606A327
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 07:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B939606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veVeT/8O
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so351942a12.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 23:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974777; x=1797579577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vflio5tLeHyYrn5nN2QzImsYEY0lCFmZ121CE4SklHw=;
        b=veVeT/8Om6IghZbTc4s3RomJQ/7YWKrESmgAZwjf+OiRnYWsVKtqsugZFA6n6tvwi7
         CI1sDPBz5+kxLyH07jVtuaK9dHq0D6emtJgBRmdH/nHJ3pe0HWeP5Z15KJUPPRJa/8GP
         V9iCbSLcdAAo5LQPUJr2TJhvDEbuh+rgPGbVShWHdO1agUFl2PKyvgqwk71yq0wX1nwG
         BOLAHG+Xf399L+aENr1bz0yiA+GuX0B1aExCPsroVjY9UU7ww18jkMlPG6PXFmk2+XaY
         gPcYGvTGbHZ9dGElue4kWhGqG6AxypOsL34uzKxaMkSMeUw2wOVpyebc5zl+n9QNW21D
         s6RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974777; x=1797579577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vflio5tLeHyYrn5nN2QzImsYEY0lCFmZ121CE4SklHw=;
        b=Fy7HRJaIxeSwoL1yWIGGEYbEAswozA5NFgS1jUxCIJWDtwoeXgH9ScqiaAdXQwgnB+
         3uskEhXr4e9dy9peTFNe2hnsq/FuinPeYNgmktYeJI7vg3EAtI4I15S4K4rqNpVgJQOb
         kkCRlVoV1C2u2GZ+gwcdpdIJsY6ILviS+D4SM2fa+tWZFtgpoo7yibgJBA6+xzvgYen+
         s/xpIqglLzUWYKsYlOaQ5KZ4yGQ+RDjyzmJc9/iOVvHC4pUfYq/ZzPx3wxfMC2BwLyuP
         IxH9fasOA5e04y5chpfxjlqoxK0PrekvF+5PiJYtQEesKRXBr50vO8HbagfJTAm+0Cs+
         B0rg==
X-Forwarded-Encrypted: i=1; AL+hErE8XW0H2g9x0tYE+12ghNy8XfyiB0I+EXSOLdork4k/YHrQ/dBUA/4ExBmELFfA9WiGwsTcnv99T2EYmyCCoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDICf6KmGqVQHro0PY+t5TmuNen0oEfFcQB/MlLjnd4EMkQUK9
	PsM25kx4zMwGBl5bsY1e4B6Hl6siLbVKaFh8ePFVjawMTLozYZdXUWrQJgnMXA==
X-Gm-Gg: AZFdTZcY9VzkbooairTN/ZPiIfLd2dwXt8wg0wqqmFY6RXh1O2STsEnc1DPe0oabeVk
	z+laWLbjafuLFWrmWPos7fqA97PFFTHcJFaWzLp0Ic+94NAAPIFu3xMFG18Xi1D/NeuKNCqlgVe
	FQFdPQ4NttHIlYS2VK/7Eg2ff0zt5APPhzzW0lEVeOJAEVQMNPpVR3zx18TKAcqbzcf6wOK9fud
	33NT9zSl7Q/X4MWfJtZTyGdedpyPXxseZfkYAwNa9oU6+z7388XpY0fuw0sPPSb36Xrx5nqTE/V
	tY7/cC0tvceeORL62sGBX5M/bBg2SB6pJ9nfJpEC6fEbOUBjodcTuj3JwlLVSOYbcocTgUfF0HQ
	MQsVdjHGo50h1+zN+ODqgaBfiviXtksunBItl0LiJg5or3Dpwa7V8bxRLBxPXTpG8qtUgZi0Cc4
	FNCRONgbdqnQJkiF5rts9CJXNOoqjFvdZ5ME7uKsyewTXlj3oNYeJGrEkOF9uR0a8BaLdA9W4gF
	vSeEsUWDWWMsPGeAqPt1b2qXh+nf/RY9v2k2mOYSfu17Y8SKwWTl7XPh1WyduOEJkZnvUuNthSJ
	GWH07FEP/o76COAsEgSBatArLNeQMwIBAJ5x8muVi6Rn2z/dKX+AckepmrmWn9ggSqMoQ9w74yT
	CQGT3TjxsQqJqE4EHh0q1FsDZVcw3gKiWqaamXJn7FUFZ9t2K9M/eWvyJrG5NooXMMtpu3F0ncg
	xWpxRu1LE1dAIaQgsLjfl3IxYwRXcpMkH8WHfcIlbjEOAnu/NK9E8n5+zBUg8=
X-Received: by 2002:a17:90b:2710:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b8ba883c5fmr1384823a91.50.1796974776684;
        Thu, 10 Dec 2026 23:39:36 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm1313094a91.2.2026.12.10.23.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:39:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 2/5] watchdog: orion: arm the pretimeout timer only when a pretimeout is set
Date: Thu, 10 Dec 2026 23:39:26 -0800
Message-ID: <20261211073929.976110-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073929.976110-1-rosenp@gmail.com>
References: <20261211073929.976110-1-rosenp@gmail.com>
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

On Armada XP and 38x, TIMER1 provides the pretimeout. The start and
ping paths load and enable it whenever the pretimeout interrupt exists,
including when no pretimeout is set. TIMER1 then gets the full timeout
and expires together with the watchdog, so every watchdog reset comes
with a pretimeout notification nobody asked for (with the panic
governor, a panic racing the reset).

On a Linksys WRT3200ACM (Armada 385) with a 5 s timeout, no pretimeout
and reset output disabled, letting the watchdog expire logged
"watchdog0: pretimeout event" about 5 ms before the expiry interrupt.
In one run the expiry interrupt was lost entirely: the pretimeout
handler acknowledges TIMER1 with a read-modify-write of the
write-0-to-clear status register, which also clears an expiry event
raised in between.

Load and enable TIMER1 only while a pretimeout is set, and disable it
otherwise, using one helper for the ping and both start paths. The start
paths keep enabling TIMER1 in the same TIMER_CTRL write as the watchdog,
so that TIMER1 never counts down while the watchdog is stopped.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 46 +++++++++++++++++++++++-------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 5125218b2d15..74d5266096ba 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -181,15 +181,33 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
 	return 0;
 }
 
+/*
+ * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
+ * otherwise it expires together with the watchdog and reports a
+ * pretimeout that was never asked for. Load its counter if needed and
+ * return the TIMER1_ENABLE_BIT value for TIMER_CTRL.
+ */
+static u32 orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
+{
+	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
+
+	if (!wdt_dev->pretimeout)
+		return 0;
+
+	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
+	       dev->reg + TIMER1_VAL_OFF);
+	return TIMER1_ENABLE_BIT;
+}
+
 static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
 	/* Reload watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		atomic_io_modify(dev->reg + TIMER_CTRL, TIMER1_ENABLE_BIT,
+				 orion_wdt_load_pretimeout(wdt_dev));
 
 	return 0;
 }
@@ -202,17 +220,14 @@ static int armada375_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -232,17 +247,14 @@ static int armada370_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
-- 
2.56.1

