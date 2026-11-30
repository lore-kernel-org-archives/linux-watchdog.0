Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079264;
	b=ueIH6vskfUhZP/CWNoZCQ0wbfrcbS25ZCB2TTS3DgkxFmsotHlZXQWcGLSTaIP8FrIQr
	 cEtla4OrWo1OZBELofQWD4Xpsrzqpc2IAZWREvM+Nyssgiwm8KGn/lrgNRaNMz0n0MzwI
	 GBeGcxky759dSGlZciXPiVPxaljqRqZ9PrBDfTKCCjjVJO1fKjIh1HTRQ464J4L3mhfwg
	 4eceXHZO75mW/Y6VHDweJTbUS27pAD2QRUKs6F1KTPuH+cMd1HhiDl2Ad0PwF2/n4OOxS
	 GAB0c0pV1w/ZVfs1iZ1pvDytyZU+3urnq0otCQsUj8VXwFtaMU8Ct9iwywMyk+yBu4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aE7l6UviEwmPxXNbjUYBQ9ZvvssSu/JhhGpC2vyLRQE=;
	b=mC0a5llYmSc2AqCNJAiNTpcPCHb6Sc6CgZ2mgZAh1YFl0GgqIXTpAu8mPQPp6zk/nSL7
	 HSgwxu3neqN6J0+Fd2CmfiA4BzO0SzIW0QTT+d9qwmH/w3a0R6UCWtEM+yZDOHZfTWTX3
	 uG3Vcy7AFsZS1yFREi/n0FmwKy6qFy677i6Ub+rJTk96xcgZMkncpx6WaPwMD2KHaH56M
	 khpPW9Vsqc04NppJ+OyNTMmpgSAUQaR5Xnju6jqqrcJ83g33o79RDa6CinNgflStSDzQT
	 4NIFkpPC2fftp6Ec++aX7KdLuIE//8bZk2RKN+A7B8M6hfvtjjNhRgdbD+K1dp6H7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CUN1i375;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6C9606A338
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 22:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6C9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CUN1i375
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so14209777eec.1
        for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 14:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079263; x=1796684063; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aE7l6UviEwmPxXNbjUYBQ9ZvvssSu/JhhGpC2vyLRQE=;
        b=CUN1i375Sc9TGvO5QY49Gmu15tzorIdF9vW/RPpvDcAbwRz9TR5CSRPm6BfCSyaG3n
         jKb9glzaWQWLhw3wpPwT7PFTkzQ6vxyAGlOyZ8LEltkfmlAEjCENhkXuszUBN+R+Ix/i
         5y7F1Z0r0pJROsaK6uvt8bdX+rxkzvsw+00hYsFMwAcungyDDWz8/wt60r/tpG4xy8qZ
         MraNwDSOmQCgu+dDjaRHeDHd9Grx3VE2jvVRLv8AB4VtvieAhJQJC7JI+IacB2c2z2do
         Cu83V4cCN0vCoufYhoReNnOqA8kK047k0T3wli11C82D9mtOHU2c4E/F6VuiraUa9RnZ
         wHsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079263; x=1796684063;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aE7l6UviEwmPxXNbjUYBQ9ZvvssSu/JhhGpC2vyLRQE=;
        b=VwmrlG6dutih/etBDUpFPdO1XjF7P2bytifkyJeFGpEVVXs9t1e+CDN+nAEJZ3ntsw
         jacz0gFXW2fjTvqeoLkZnifE+0cnUvNNrZ4UVHqpj7xXQrGn1jXRcbAubh/xwaUDnNUP
         /mFXpLfCWTSXYZUoGV3BwvKqtTZkTm8Qol1hOXEDGWg53pzo2CeqcHTJHGxvxOgIJmzo
         +oJ/fo88CHtVkUBr7uM1YyRNn8v14J9FXckSNC0iFxaVLfQ91ck1weS5LE69VWPYv/Lh
         DP3rNat0NWbKA6m0/9D3GZCwq2kzd9rPVQHoBQCPdpfLqNmT/n1eYynxiqpehR2cmk3K
         DjjA==
X-Forwarded-Encrypted: i=1; AL+hErGRD7vfxwiBKZUHj5W+tWL5ggaGQlVY/t0rWHykt/eSK62UKMJFpsf6ocUtGn5l3A4/e96uCTI08EQsUVXR+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DOshTnYDdX6UBXp9whRfb74Ka2Z3dkXZbFiNt5JA4+YT3MNJg
	nJ8/msA9IRlgKNituyDrgsChLUnOBH/PNEeHTjrPPs0jkbxg7XgVSigJR9lgc7bMurtL7EwK3yn
	1Fu+heiAf/A==
X-Received: from dybla7.prod.google.com ([2002:a05:7301:1a87:b0:381:610e:404b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e9d9:10b0:386:ce20:31c6
 with SMTP id 5a478bee46e88-386ce20334emr21675448eec.29.1796079263142; Mon, 30
 Nov 2026 14:54:23 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:08 -0800
In-Reply-To: <20261130225410.98349-1-irogers@google.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-5-irogers@google.com>
Subject: [PATCH 4/5] watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Laxman Dewangan <ldewangan@nvidia.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in max77620_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: ff3bb2f5c3cd ("watchdog: max77620: Add support for watchdog timer")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/max77620_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/max77620_wdt.c b/drivers/watchdog/max77620_wdt.c
index 4fc8a858d221..ad2b497f7c9a 100644
--- a/drivers/watchdog/max77620_wdt.c
+++ b/drivers/watchdog/max77620_wdt.c
@@ -148,6 +148,7 @@ static const struct watchdog_info max77620_wdt_info = {
 };
 
 static const struct watchdog_ops max77620_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= max77620_wdt_start,
 	.stop		= max77620_wdt_stop,
 	.ping		= max77620_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog

