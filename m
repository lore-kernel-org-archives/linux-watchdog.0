Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079256;
	b=KBAjx9UWDKw4Aia0R5f3nAB5q9R0vSRk9LTVzGN732ofWoBmiHiNLHM7t+zs3SXPCD19
	 j2YiOa4oPAc2UYC9zNu6ZfochawleizQir8a9QTsIN1nf7sobq/z8cgQ34BY3A5r9r96a
	 Keu/VFZoEKyEoVNXq0zp/bAvnvQkTOv7DkiBk7nyd1lCNebeKlcGYRCDRP59pz9vQpc4D
	 Nd3o0Qiyvc+RLD7V2RuRW6QYDeuLYfQpWeQXfnhgaMZK45/2LZEUhsQchPNspfXRvY29u
	 CQLz08u4HgUp7fbLRe8GhFM07LNrB+Xg6JrKD9AutlanOePzl7eCq3g084utevUaPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
	b=Z2b2w9pkAYisbWr22XI8FQL//AOB6cqzFiQPm+eSgB0DTnetDPY9SbG6Wy+F9Q/BZOZk
	 RiPrSu73O2IanV+RGBkeiAflmPccxi6wiwmEerZ1deVc42WCjemiB5BXJ+xJRlXN8uBKv
	 mvl7Q9JxNCj6Ymc2eG+87mgk6KssIh5DK3D3e2raZpPad9OHZAkS9XJUBIH8NkprrRXP4
	 QznGEraMpqHcg6C4ZtExdo+sJY+vUfwy0n1u1OVszdhIGZ21sSm7eFYVn9imUMRsY0dpQ
	 iXwVGWSjwQov1kXC4hhrSO7qfsnkPtXCMleE2Lmlt87XPzyiQJBl3qO87HQGF3xNhXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="RZ/anhKk";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC7E606A329
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 22:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC7E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ/anhKk
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b793871dcso6215084eaf.2
        for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 14:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079255; x=1796684055; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
        b=RZ/anhKkJHaMevL24r9RNh7fz3rGRKkG4CO3qmqcuN3SRBPOcDguJIElbem7StLifD
         hOgWhb+afvE0yWaDdvBTkjyZfdmUM4LbVtkPBcTSTYvqz7w/Kp2nVk7f769ZOhQcBbMf
         W+PkpRNbJzjoGjE8MR41Z3A7riIPFc9UZGk0LOWBCKtj5O0v1VBkMgaRgeapC9mP3J8T
         IhS+ZRebpGMJaxkg/tp2IiWVaq3o4BJ1fha/OCssDQWnPFQlmiEIRs12HmpYsRgoEKXk
         14KHkICmkBNE9jv/M4AabcP5b6So8vMoo4ltsEMoF3ZmIPONcEig/maHmFcLLvLs/Gtx
         f4gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079255; x=1796684055;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
        b=rSnmvT2unNEXzXXtmweCfLtb51sU6cw2gIj4pTHm2Y8tUcVLwy287f36ROFqABF2gf
         aRkTc6lDkbqxRDAfTD+opV5WjQ2KLEomFlo0t0uhNA1t5/MbjuVt7sXJNnSK8uQUZKW2
         DTGqAWvf4uB160ybYZ8hzeecR2QnXo+rsbuplVSpB3+VBGeN2mf2LX7Nct4vPsDOMvcA
         ecX3pcd0FmtsjTljRHrAwsaK51+SqZ/0JdtwlJPdEefJB80yDWLDfMYUNj5UVwlWCuCM
         6+tSjDTIrxOOJqd/K/6l2CItICEXh5qif0hhekUCz/vfxZNyNyrHcU8eTDuiWossx14Q
         sEdQ==
X-Forwarded-Encrypted: i=1; AL+hErEndoAyZ/NPED62ddm/23baXWo/lrbdIw9SyxGl5GxNW2S7TIbYb24gDyzYApkn6+XEt2aq+4Oo7EKvMVqA6w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ca3+SVI9EtmHZZmefOYZcBzuCZ074uKsP3SykAgWOcJQ7/igF
	RxuPhUKQk+0Y7YYf6de7e+pXBv+IC3ZdpyPMrxFbz+emJlzWr5GZu2UVyz9kbPQLQ9SqlRQJTfZ
	AYzd1M6AT2w==
X-Received: from oobep8.prod.google.com ([2002:a05:6820:f48:b0:71a:e5ef:129])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:418c:b0:71b:36d:65b4
 with SMTP id 006d021491bc7-71b395cbaa7mr26188606eaf.54.1796079254678; Mon, 30
 Nov 2026 14:54:14 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:04 -0800
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-1-irogers@google.com>
Subject: [PATCH 0/5] watchdog: Set missing .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) so a modular
watchdog driver cannot be unloaded while /dev/watchdog is open. Five
modular watchdog drivers omit .owner = THIS_MODULE in their const struct
watchdog_ops definitions, leaving wdd->ops->owner NULL.

Split per driver to simplify review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All five drivers were build-tested as
modules (-DMODULE) with LLVM=1.

Ian Rogers (5):
  watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

 drivers/watchdog/arm_smc_wdt.c    | 2 ++
 drivers/watchdog/bd96801_wdt.c    | 1 +
 drivers/watchdog/ebc-c384_wdt.c   | 1 +
 drivers/watchdog/max77620_wdt.c   | 1 +
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 5 files changed, 6 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

