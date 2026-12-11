Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969955;
	b=GMFyy2REAIEQIawIPK5tBbpts5CSHsvarCyfyJd3h7+d1U8uJT3ARhupMh35+TqF72uc
	 UebQ1p9rj1i6Wo4DNN3ZD5UslJ8dsGORZ5pr2Mdy6T/bkFnJDEP/MfCi5XMeWgsAKF58D
	 L1Tej8A5IY5Wl09uoUm4uZdx92JY3FQgsI2i7lAjeuGCAmQq5i+67re+IkJr36Ijkzx4Q
	 PoO3rUWIeciaZ4hp7Yvl2ooad+Er/DtNMX4OQlAG6l7YA+2PleXhWva9RroLLTPjNbAiH
	 hMNc1ROxAe/xflFatG3nPEccNsyhXJj6oM01fBFLMBu/wslxOIFVFRYNS4Mum/ExzHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQ9xiwGQkrRHTBhgFWcYYhznqd17F7ErohetHi14xy8=;
	b=GWB5wy8KkUzY4cXffXeetat2QwhSdl2QMwcre9jevmMoF7XXGlOsrISDymgUjK+pjqMA
	 E80Tx9koibZy1nz1HfoFH9LrQQJA1PjkLEfbUPYST6JXWCAjOjIj+v0woxqYMHLChuzFJ
	 qk93wDEJRtZFN2fTuSLXQN8IZW6zYrbehrM8JYqAwYPIZ2paQYVvdXFm5Aev6MklC0Re/
	 807E90ZWM6l4+OjpY5He8b3RepN9CKx8165RdO5nHuaJgiQTEx5drho53GRf0yg3o/wzV
	 KCOHFlNgANJ+NtSjsXrBDb3F/KsaIMt73oJExmcHeu8xa/yq6551TfzcHyxm2faxeJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCmYx7Ev;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AE0606A69F
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AE0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCmYx7Ev
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so810818eec.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 22:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969950; x=1797574750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ9xiwGQkrRHTBhgFWcYYhznqd17F7ErohetHi14xy8=;
        b=aCmYx7EvQiKRkUFQt7JlboyQd1IJ9LtbvBXlrTDB7E6IiqBexuHmIKWr2d/wA6CcZK
         3C3vbTMNjF1fEhc7rPVL6KKTDzE+qbvrqEY3f+11PamiY0E8SaEfRZbN/F0HsphEr/dV
         HNlaYHJOgtkSNeICNrShySOuIwi1xSCgtgH9JpGnMHFQbxIv73ewn776YOrUPgjpYoro
         Kv5eb5vtmaGIyudAdy96gXXEc3Uvv3yEthwPybqSxSxIA0aJh+fJA1s8a4S4wcXoxPGP
         gajWM9qOZ3E9vs0SaYXPR75q2urkalTbtw+nz6YM7GfIPHPnhoo8w7H7+xbTEFhEt8GG
         2IwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969950; x=1797574750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQ9xiwGQkrRHTBhgFWcYYhznqd17F7ErohetHi14xy8=;
        b=G0aI8KCu3w+wh4GBrcTMePuHbJZ3AwyDw81iUQ6vYtgF3LFAQVMSp+83l6NdIgXPcq
         ZjD+Z3dml2rcy4GNgoUnEx1KUeBa2nJvyvRjZT7TQ45fWL2FkIdpe8LjN1hPSFP9Sb6R
         kkqghhFF5do6GX8mOPxvh94NZUHPH7GggTBbYfqwrmVN4WdxcTYURItyWVhgHNv8aD4z
         chz6BPOZ68e4pR/vjjB54sGSd959qw3OF2hPFwOVumACXcKagDVr2sOQzTzzv+6WLpkQ
         oz6PMeV9FirYk1Yu0Ge0u2wlvNSBBWqBTqX/HpR4EsuOOuMUW0V0L9jRiK9+khwQBEWl
         kPSw==
X-Forwarded-Encrypted: i=1; AL+hErHIxJzw+mJkUqOWXKqtd0mEIYzgNi1Js+CkBQ70yDiE+3/E/DJM0v9gSjRHLMoyvvdVxa2+0YeewxCzhy0+ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uFK+FzNNuUiairC98duHOw/qjW10NF+Abx0ztxRSiJ2Nkd2wQVs
	1kifZk0uvd/jeuorAHijdVC9UkAMPZZ0MhhVQPEKeABP/xN4iK30iLfy
X-Gm-Gg: AZFdTZdV/vyqgFQY8nWEk1znpJs7EcudjUBVhSGzyCTupeacBTXaTtW86oaoWhqxNyK
	U4Hk+Y27fnr4sns1MetXmHDQzci3ITVSDPOEHHlrHeGeD0OH62GULYqBolz7Dis6bInQJQrVstd
	3XWsd0Z6EQS3/iQzes0/pSPVTEci+MnntTorIpHPDwxVgjRDWdPQJ0teM4zs0btjfJ6tvt+ztk8
	KfbHOozJGwewE+MpiFfiiiuRGGjJCxSewlei48tFIQ5AHJhIn8Cjmuzp0JjhdRREshZ3M5eyE5y
	pOXBTZsw7YzGR5fHf3NVW4Jdq56Ka2cmYrobtK/JLBQ7IuS2YWPMp0POgPVZ5iijEHP3nkdjXvn
	elS6DCWwONcnxSycfAA7sg/cAC8ckc+dupf5sEzj7f27/FW1NJqAOmWbrVAL24MdXPgBaB5Xxul
	bNdHwC8jwteNPF1HwD1D+rgpZN8SZfSeJauEyEqMATwIhj+0YzYE0wiw6clgwTN/tYSmMtyg2RT
	GgLenT2B05j78c22vSK4WV+N4+iS3t1Wecl4ZrEylQoSs4xXiEvNaAbd3ElDkg+mYtsdpE1mZNb
	EJ13Z7Z8bGikmsjdICT3F0Mt0tydLcB7PlgcWZUgzDLcOiKhajyv8+PWE32Cr+Mit4MSOiQ0DBx
	ymBX3P1Ur+8ZJsZqjbtAtkUuYgKuIrkTyWJ4SIYpyVLqWs644iyk2JCA8o1JGkFMd/LZHxk4Uw7
	Er07oKYKD85Ha3i/JJbd5eLTge5KcRSZM0jDo4VofJiZnTtb3nZMJieW/0Hik=
X-Received: by 2002:a05:7300:a90d:b0:389:147a:fc4d with SMTP id 5a478bee46e88-389e368c3c3mr1371857eec.39.1796969950177;
        Thu, 10 Dec 2026 22:19:10 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460535sm2430328eec.1.2026.12.10.22.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:19:09 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v1 1/5] watchdog: orion: clear pending timer events when stopping on Armada
Date: Thu, 10 Dec 2026 22:18:32 -0800
Message-ID: <20261211061836.888341-2-rosenp@gmail.com>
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

On Armada SoCs the expiry and pretimeout interrupts are driven by the
WDT expired and TIMER1 bits of the timer events status register, and
nothing clears them while the watchdog is stopped. Probe stops a
watchdog that is not running and then requests both interrupts, so a
pending event left behind by an earlier user is delivered right away:
the expiry handler panics the machine, and the pretimeout handler
reports a pretimeout for a watchdog that is not even registered yet.

Seen on a Linksys WRT3200ACM (Armada 385) by letting the watchdog
count down with reset output disabled, then loading the driver: the
expiry interrupt fired during probe and the board rebooted from the
panic. With a pending TIMER1 event, probe logged "watchdog0: pretimeout
event".

Clear both bits in the Armada stop paths, so a stopped watchdog never
has an event pending and the interrupts are requested without one.

Fixes: 463f96e0cdac ("watchdog: orion: Add support for Armada 370 and Armada XP SoC")
Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 3417e22d71e2..dacd29b43fc8 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -310,6 +310,10 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 		mask |= TIMER1_ENABLE_BIT;
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS,
+			 WDT_A370_EXPIRED | TIMER1_STATUS_BIT, 0);
+
 	return 0;
 }
 
@@ -329,6 +333,10 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 		mask |= TIMER1_ENABLE_BIT;
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS,
+			 WDT_A370_EXPIRED | TIMER1_STATUS_BIT, 0);
+
 	return 0;
 }
 
-- 
2.56.1

