Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445424;
	b=hSyiX8WcA0oioJMJV4ZNzQa8PqQ1WvRFBH53lONruOmDyZ9sgTXbEV0qAgjqxfSlhxDG
	 PSRWJQZmORNkQNxV4TdPR9UvPt3Hpa5qLRFZs4QmbOWTZ1vl2TPaPZeSi9GTiZVmPB9Ps
	 s6JQfHZ6Bm4t1NFg7m7eOPTbCmfvzgofG/VBhURFfjoWXlzQeE7ge/WKS9QhCqz1rXYg0
	 eh0AtmKLy+dFINQ9mxVySYermfeeQXRI+ziXvALU2UNanilsiqGyz15KJ0m2aDzE+dM/d
	 lLXIwMYR2XIKI+gkIM0Ov/BP/LhoMfyxqxfhC4CLl69goQZajcfiukKlHahSCElBYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
	b=NOW0IUEmil3c8bIwlsiFLO/k2lNK9qsKne9oeprGgyw8l9rtr5EmLEv2dgzGLUGlvqPP
	 sGU0IxvnMDriy8SCqOw/mMGq9gDjONt8M4nMqDAizgME+26+6Qze4CJWi2NpiF+Yt4qIW
	 rNLNWuDD333KIkWdY7Szeb3s3ZT5C7HCmMYNUoTqOh1FRWZ1A5ZlFsbEMXq7mlpBI9800
	 sSSbWcWuscHBugKpNb61pjxRLn32EsXP9wMDLHVg9mDqwpM7cLnB2X/GMgMzR22zVMLir
	 Zf6P6dj1A/6b4xcPWOWZU4ELUPertjUToo5XvY0rM+ic1XO+4MGOt3DruKgZNgCsvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCVBQ0ty;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41CB606A6A6
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41CB606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCVBQ0ty
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso6500322eec.1
        for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 10:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445423; x=1798050223; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
        b=DCVBQ0tyoNooqK0QQochLtREn0ymqG5yA6g5FsWuzIhRCPPzLw8WtZtXCPgY9riMsd
         IBD/1Lxo/2BCxVTGJc0QnQSRZc/r2IkvgV9ob1ii0/g20jhroyt2ilyClFLim56M/Wmn
         2bKyEIu6smxbt0wmYb6YkjjhHgqAYi9dFwarMaYCmvvvRGYiAkYSL+R+GNqHM3JO3Txg
         Ym96m5f51uC6Unsr19Q/V33JVIB6TXA2lweh6J/itdIH9IaigWKhXgcNQp1ZtiiiBsZj
         cdPJNzj0lK532dvE5Ryu1VgiYWKHf12sKr24yZTu+eZ7NF9U+TCHzBFHgLO/aw0hEHwr
         P2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445423; x=1798050223;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
        b=ihKYVL+oqmIgdCRHNhLzhUzsv9lzZnDwEv6JZAOoO2/Y9MjaNGEZ2sEbDXBIKcSSie
         HnejcMFsYmbkCrMLWeoUsgY27Mz9mrsOgXaSNX2ZfkN91dr7bXlwGuQ2VBVem34cIuuH
         KhCfZvMA7YBL0P2AOjYMipA3GosHBDP1Mpddv3dMZ8gMwvAGgcLxfMH8voQtFpSmCwlx
         esExW5axQLXYKQdav5NKegp0KGTjDFcJB5mboxEYHmQ66SALv5awQYiUSD7LOW/BO4Gw
         UCaoWiiul+LnCuFrmly4nbwGZXalqs2Cp1pQQ6okJIIYQqHb5OJ2WXauinPuQ9Q0+Y7R
         XKKQ==
X-Forwarded-Encrypted: i=1; AL+hErFs2HN38n8k7+OOOV2dsSzAcFK1k893AVglkCt6cymnjqaei+7zxYdIuvDw/wEmqe/zWMoIjmo8BXqbyg/6/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUV+3CLJlOgaHbvSW+3IPKZkiqLjjOpklLQnsLEHxysYEa0YF5
	nSIDcskYaD/oRI9s8/tHW++f5IO1rnjHA+dvPCiiSFUKppCG1qoeNVkruxYLDg+vISOzVUgpD+q
	nKFUfQhVU7Q==
X-Received: from dycnr14-n1.prod.google.com ([2002:a05:7300:e9ce:10b0:385:8165:80dc])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f691:b0:389:cbb7:257f
 with SMTP id 5a478bee46e88-38a577d55a8mr3793630eec.26.1797445422594; Wed, 16
 Dec 2026 10:23:42 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:36 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-5-mrungta@google.com>
Subject: [PATCH v5 4/5] watchdog: qcom: Avoid bark interrupt during watchdog restart
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

qcom_wdt_restart() currently programs WDT_BARK_TIME equal to
WDT_BITE_TIME (128ms). When using the watchdog to restart the system,
only the hardware reset bite is desired, not a bark pretimeout
interrupt. AI-assisted patch review (Sashiko) noted that a bark
interrupt (especially when registered as a pseudo-NMI) could race with
the bite if watchdog restart is invoked.

Set WDT_BARK_TIME to the maximum supported timeout (wdd->max_timeout *
wdt->rate) so the 128ms bite always expires first. This adds no
runtime overhead and preserves normal restart behavior as a simple
defensive safeguard.

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 drivers/watchdog/qcom-wdt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 289e79d8943..41a22046b02 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -131,7 +131,12 @@ static int qcom_wdt_restart(struct watchdog_device *wdd, unsigned long action,
 
 	writel(0, wdt_addr(wdt, WDT_EN));
 	writel(1, wdt_addr(wdt, WDT_RST));
-	writel(timeout, wdt_addr(wdt, WDT_BARK_TIME));
+	/*
+	 * We only want the watchdog bite to reset the system, not a bark
+	 * pretimeout interrupt. Set bark to the maximum supported timeout so
+	 * the 128ms bite always fires first (even if bark is an NMI).
+	 */
+	writel(wdd->max_timeout * wdt->rate, wdt_addr(wdt, WDT_BARK_TIME));
 	writel(timeout, wdt_addr(wdt, WDT_BITE_TIME));
 	writel(QCOM_WDT_ENABLE, wdt_addr(wdt, WDT_EN));
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

