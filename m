Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079260;
	b=5PhN8w63Ls1rL9zFEvbVO97pOs2vIYUXJXGcH672B5IPeJH+ALQKZpJktokr/0n0lF31
	 TMrfSl9oV292kxcSKZQ9yTjaoeAIN0U9vG4TzMV0gvgwykLkuHipefksDEksycviWbKAh
	 BpPb+1rqnUWNlRu1NpXIzJdS2kDDUSn7zHn3zoyHP2uoauxCXQ2H09CpccOruPOZh6dNj
	 E2QzNNXQ7WjmkZ6om/FeUHQW0wMgWOBLkaKsJ1RLmHqmFvGP5mFJ7Tof40srFE9GrnhpU
	 11g95rd55iI2iEmHevA1oA3+YZyA3Nb/6FVJwOre1dTw0oBcs37PR5dwL3RFzROcnUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
	b=a47Rw5l2xjYkE/RiQ+s82WRCT3YLZI7uLwn2LiG9JTIFf+JncJ3Gn6/CqYdJ2IAgDz2k
	 eoUQhOrKNomrLQAAHyfeIT2o+qxOqXfoG9Zt/VkCvs9Y1mAcsHpRQNgDRVyP8AL6eP0ZN
	 fnNbgiECOkD6/rcIhRJlZ2LPGvWfYxl5W6kJw+ra+acHzpml57CaXh8Yla0acNxGliEu1
	 7mjH4K45+hqpS7LWaXxXWCI9DjVE0TeVXMb3EIwAATnzLTnKmCn0soDSbEYM0jMZqsVdZ
	 QsQ0Q4CBqrdsD1OmGeBo9zCj+RDPg2I3w/0I2mZXO8IEL3+exIiDxnaj/a3VFpyDQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bk01dNfG;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B676606A33E
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 22:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B676606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bk01dNfG
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so10563588eec.1
        for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 14:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079259; x=1796684059; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
        b=bk01dNfG4OinFvgjhun7CZ052RBrjcMzcRnDe42ygZ5QPGzZBHikjcsY5WxBKlFSTi
         gE6Dfo+1j/BEx9GkDDBRFTjsjDREXxFkybwB6Ol+89Bts/vzjLQqcbyNXa/KyiSZ/iJv
         RLW/ZsAkZLJgUSltmtBma6sPNrYfxjTWb97ZFnLr97naU5l+TWt5FDIQc2aSFdi4WvvC
         OaxO4fvO5UUWKgS6xW1Zzc5jVdoUvLiQIo6hDE/uCpsnCL7qrq//DpIu9s39AtmU7bS7
         0AOAL9kUmrcrhuYT739dAtPALSBRF58vz7TGVW/lYVeX8R50kZE4wuvQwu+W1bo5zUil
         3jgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079259; x=1796684059;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
        b=vNotmsldILoN4Aw4yT9L9sVoMNPlhtqU96gYf8s2fcO9qJvwHxYa71QRllg5HOr7J+
         /bIVmMpRB6r22c7M+oxMCQQ/jh0LC4bvTjlsWdy/GYD8H3vYodpdKmosk6HtgsZ+aMLc
         a5arswkEjyXNi9T+/d0voFa1yJ/dzDgHjrOavV0yIfpPebhKwuNAetbpWO4rkJ4ClNED
         JCgp7D7Y8dM6tA0tTyMz8yOuVEKiVzS37NbABgFz27j/acGaHyc4j/PoO4dxtzip/dTc
         F17fr3H08HHt+tbwXKaa3+uc3ToovFOMQdI6F88Q45oFYS9Il/KmcVLE4xDJCkIhKEIS
         EADA==
X-Forwarded-Encrypted: i=1; AL+hErFO8jPv/p9LXdqzpulvAZb98DtY3OwPpfRT9FC2RClRr+NSRB3uWcOiu9QIJIKEJ/UkYbBP+lZhYKVp3acgJg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8gqUXgDW2UnoaVTw05ghkiwLly3TKhqLXbqdM3p4HutxFaFdZZ
	XVDd0pIzxBZWiI0Uv3fYI73wXdD0LGyL3dZ/ls3Qyzs2ks/vTC3B6iQFJQahMWb6Ha7GM8gTNxY
	C9kl1EtjwjA==
X-Received: from dycnn7.prod.google.com ([2002:a05:7301:1407:b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5994:b0:386:a915:8b97
 with SMTP id 5a478bee46e88-386a9158dcamr33170425eec.27.1796079259012; Mon, 30
 Nov 2026 14:54:19 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:06 -0800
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
Message-ID: <20261130225410.98349-3-irogers@google.com>
Subject: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/bd96801_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/bd96801_wdt.c b/drivers/watchdog/bd96801_wdt.c
index ce93a900b0be..38d14b22b09d 100644
--- a/drivers/watchdog/bd96801_wdt.c
+++ b/drivers/watchdog/bd96801_wdt.c
@@ -94,6 +94,7 @@ static const struct watchdog_info bd96801_wdt_info = {
 };
 
 static const struct watchdog_ops bd96801_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= bd96801_wdt_start,
 	.stop		= bd96801_wdt_stop,
 	.ping		= bd96801_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog

