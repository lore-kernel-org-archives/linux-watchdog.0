Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079258;
	b=OOoiEPGW2p/o0jJzI0176prGX3mJl8HzoRlUmtKG5lIcG99ZjP70RZ3tFWjM8uDiwXsg
	 W3yEkhN0Ld7VPrcQ/QD74CFoab0Wk+t0MpDpZmGrhNpJr2EbAg9KbgPUcZVKHfzK394WS
	 vtig9fnCe3drE+TeHnNpXjUC0Oi7C5GTCeAwu08zW94bknXbidzKN21RaL/CWWEhQbjhi
	 0LXtF7qmPGWmP420hEXN1/fSsWrEoZZFHtq5b/8mmWd/ITZCHTTHQgJu9Vr2tTfybIqT5
	 FG9zErMAVdiB3TSg8LJphZiFdT2Js+L0nzrn5NrAxTadYIcG+ofA+8LQ6iNmcSBEnKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sMhFnRnpZm8BNiXanwO7e9eiVIpyjCLLIIHzOZEi7fQ=;
	b=waETzdfSTOtW6K/+SPSBjiNNmV5DO4ooHRZLy5nGHpsk5fRpGacLEpkPgaKEj0tU9H/A
	 mR2pU7xjMVcU3OMNgXAzVrPv1SdCHZ+qo3+Qq1lqqQjgjgtNhyqVMIPUjbeX1LlE1vo5R
	 IUE4QhiIqz67A4LvUQG/poW/h5O29zWTf8F6Gt1HyabXbkILEnbfPtheNoEVIgIaoyX4Y
	 OaZO1dUbPDb0jma+AuVbwSBgGxcFwxw9tg9XAS+t8Lky/6LhjCO2VtnnVGaomCuVLFEkV
	 l70HW0cCKw6Fvk4ZFVEBf+mr0wnx1GpjgHLB2mu8+E9+GGN5JTWIEC4YZUYJ4ZfMA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CsSPNhv4;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038EC606A332
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 22:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038EC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CsSPNhv4
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so14023985c88.0
        for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 14:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079257; x=1796684057; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMhFnRnpZm8BNiXanwO7e9eiVIpyjCLLIIHzOZEi7fQ=;
        b=CsSPNhv4GXnMUUwDW+bQmq8HqD3ikX8Zqk8YSqsrolfno/RWninQvq+UIrQRvmy35k
         cTpGsQHp3amXnsChgE/DdsTP9COvkJBdIn4T3wb0+O23ihzxZnEUVS0cLyaQUuaL1JqV
         V3j1kPVNFCuBnXrFVVuzzZ4bUjvaOCcJHuO0FJgqOPpkHr+BJn5GHdyuXNR0Xq4kR9ZN
         wmEOyFRwJvLG53PYUh++yq2sAa5qtmbobOuzubsvmLIr/ZXrlUrltbab2qVtQk5a7w+P
         Z2pygDozIbrl+TmTE6kQF9ZbtvMs5XzATPknqj4w9rZc0etmqYfuGttQESADdfK4rs6A
         qglw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079257; x=1796684057;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMhFnRnpZm8BNiXanwO7e9eiVIpyjCLLIIHzOZEi7fQ=;
        b=S11FiYdVIDnYZQHdzHDhRbn0SfjTZMzO1jVz09fYCczMUo+GbkWa4SHD9YtxpnrB+S
         a1JpqqJZHZBuKZBklNzAacw9MtHXnhe2rxche2IAAYju4Zn8AViIn78E2a4Yec+Yc0y0
         qqR/WVGm5M3Gf8BnrMLz9f1y/3olJzha34fudVhWOYEaizSE5pbDVNwTwuE/rAFP8qCr
         3A9sByUsuff4kyGAwraOHbgcRqNr0P+eiUJs+PIR3pUdsYOtDBaM2uJ4y5Uv9LKiagay
         XwmtppVjHb1+LzY/56fElBOkbMQhRPUohk2Vyb9IsnUInZ44/RVgTmq+BtsXT3zh4Q0/
         ldKg==
X-Forwarded-Encrypted: i=1; AL+hErGRI8DYdIjBqZLtP/SFkIxNyLvjvqVLqVWNDqJEXCShncoaeq2bG0LP+EomEn8mVwfIXdr89r5oxTRSLAslzw==@vger.kernel.org
X-Gm-Message-State: APuU4Z90DNdyczINbIFO+pOqMTCZlBR9uX3ObHOlEPYTjRNCV/mggFLh
	tcKNNMyH5aNWWJPCibEY9iwHh/PoJM+Y6kMFbI6GsL4Q6VTg+c1jDbUEOimuZGarbD79MyADKRd
	rDjQSpBkrFQ==
X-Received: from dlfz24-n1.prod.google.com ([2002:a05:701a:8458:10b0:1b5:b752:2531])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2202:b0:1b5:b713:5863
 with SMTP id a92af1059eb24-1b5b7135915mr2084703c88.20.1796079256822; Mon, 30
 Nov 2026 14:54:16 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:05 -0800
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
Message-ID: <20261130225410.98349-2-irogers@google.com>
Subject: [PATCH 1/5] watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Julius Werner <jwerner@chromium.org>, Evan Benn <evanbenn@chromium.org>, 
	Antonio Borneo <antonio.borneo@foss.st.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in smcwd_ops and smcwd_timeleft_ops, found with
Clang's require_explicit_initialization attribute.

Fixes: 72a9e7fea586 ("watchdog: Add new arm_smc_wdt watchdog driver")
Fixes: cc0df5eba1b3 ("watchdog: arm_smc_wdt: get wdt status through SMCWD_GET_TIMELEFT")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/arm_smc_wdt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/watchdog/arm_smc_wdt.c b/drivers/watchdog/arm_smc_wdt.c
index 479863450a9c..e593ee8f23c0 100644
--- a/drivers/watchdog/arm_smc_wdt.c
+++ b/drivers/watchdog/arm_smc_wdt.c
@@ -97,6 +97,7 @@ static const struct watchdog_info smcwd_info = {
 };
 
 static const struct watchdog_ops smcwd_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
@@ -104,6 +105,7 @@ static const struct watchdog_ops smcwd_ops = {
 };
 
 static const struct watchdog_ops smcwd_timeleft_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
-- 
2.56.1.839.g22a8290db9-goog

