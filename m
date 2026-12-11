Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986228;
	b=Wo3MnYUobnXVYkNoXp4WWsXoVBUVMLiPSm1kho0tN7IRRncDT07mamGMH6S3dJjf1o0T
	 sUDWfnaaiyxlJSsDhpe4NtAHKDhd1nYghtRvqlPeiognwYc3hRLTOVZ/QpF5x3evd3hQK
	 zbIChv2/iuBUwin9pVVD7NNQvUhYdMt3EqcIgIDubn2qX8huQt6Nn+CCPAc1ZAOlvWdew
	 TPui/A9SIjqtztoEhXnctlXd891KzIX5tO0BQeP6FbkrMxYVEnHeB/FxZoU6rCi4N9X65
	 X/x9MQ+1v9a27B0Km7q/RG52ui0gIRV/aw6BabxN8MHlXmjzCRl4sZ4KflbpTsS6NqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c6wRGTugvnji/yY42hk4d5gdK54h0OijG/YQOUaxCqg=;
	b=eGiL+bTGJxEeLC419b+jQ4jAERGqcwWPIkVu4PA/oCwCn2ckLAazm3uD2xJOCFa2ajMS
	 m6QsDOEHgAZV6RgRL0uIKNkARl/ggip0C1RuNONIti79INbsavjDqnEkSHCLOrJNiQILS
	 pdpX+Wv+sk8UJ90jDJrVCIHbg5HtRzDVV8VYlLa6mWFGFwFW/fj7nYjj63OEbqdzCch1c
	 WQA8O78iqDGe0r60lzLGJLpqLZl2s5hvG4NMB5LDJkrxtZVtNn9P2f52v+iSM5lP1K7nW
	 UNoH/DHHlbF+k2I4oXZ6uVHqGYlTERQ4QhFeJ87V6/kI7l+3OG+i6T9IilUKyCQSlEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIcS56Ft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9E5606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIcS56Ft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAA91F0092B;
	Fri, 11 Dec 2026 10:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986227;
	bh=c6wRGTugvnji/yY42hk4d5gdK54h0OijG/YQOUaxCqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FIcS56FtQ+t2CYze0PpUyr1E9TUPTR0kUOWuTwqEXqPLfleaMxRsAFvSm9aXgDldP
	 WvTFNLdbq1yuaccpvbQKbTasBScP4faaANGZD5yP5OHgSBVom7JpJ6P+tmW81/YnBy
	 ApRWpB+82vQj1kSFk9G+eYyRyzMDCKQYXv19xtyeOUJhusB7jv+U9LaGUQ2H/98r9B
	 PNSEYWgYnW5SLeo5Jhjjh+Cbj/s74Zn3on5au0CqePC0061suGKUR+iypCxhLngWtK
	 3OZdFg8g47ATWDRG2tHMEeWT1TdWAybeGTbw5hFLzvaz8EbaKkmazlJyEEXfNX8Osj
	 kFydOzw0GKkCA==
Message-ID: <sashiko-outbox-263159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: aspeed: bound the timeout before programming
 the reload value
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211101657.1859918-1-zhugl3@xiaopeng.com>
References: <20261211101657.1859918-1-zhugl3@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:50:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: aspeed: missing Fixes trailer referencing efa859f7d786
--

commit e8211f24760aedf79acc91a80522d2b3a50f43b6
Author: Liu Chao <liuc63@xiaopeng.com>

> watchdog: aspeed: bound the timeout before programming the reload value
>
> aspeed_wdt_start() programs the reload value of the watchdog from the
> timeout in seconds:
>
>     aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
>
> The driver advertises max_hw_heartbeat_ms, so the core lets a timeout of =
up
> to UINT_MAX / 1000 seconds through and expects the driver to clamp it. The
> register holds 32 bits at 1MHz, which is exactly what
> aspeed_wdt_set_timeout() accounts for:
>
>     actual =3D min(timeout, wdd->max_hw_heartbeat_ms / 1000);
>
> aspeed_wdt_start() does not, and a large timeout makes the multiplication
> overflow so an unrelated reload value is written when the watchdog is
> started.
>
> Clamp the timeout the same way as aspeed_wdt_set_timeout() does.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This fixes a timeout overflow in aspeed_wdt_start() introduced when the
driver was added.  Should this include a Fixes tag for stable tracking?

  Fixes: efa859f7d786 ("watchdog: Add Aspeed watchdog driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101657.1859=
918-1-zhugl3@xiaopeng.com?part=3D1
