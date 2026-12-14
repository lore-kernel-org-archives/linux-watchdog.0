Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=z/Z6nWVWjnb8ogB6tSlLmAAXInt0RozVA1SMlilvKBYS1hj4O23gjrwi+GLbK+GDoVKb
	 k+zivenAjuw9HpGv7NEaVnXBQKnw8Eee1lerTFUCcmmM9jHzTNFQMfmwzG7KmltakrXtm
	 8qwZBXQtsbiqI1XDmbAI1Hv2j8y6UITi56HDFiBRMBYPyFxSJr41pWf8/4KnFxFyNlxut
	 hId9H31mW1j2BdvjIIaxJioh74952eTm2iV39w3iIl4o00YPtjzLuDQownq8/9q2jHJ0I
	 cQVOYv4MYuufg13B2rVEkoa/9YiYCTKxILn3Z7hqVodpynjF4Qn30N1vw65v+awWJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yrr9kkuSnsheOItCk9wd5ZgUOsIbcUZsN82AA5PcSzM=;
	b=0HnKyoht5REhVmK1TPYIbHLNo7u6irIJv5Efj6/RQSIuPyyzU9sR/+z/xhVE+6fgy4PE
	 qa1McFesVnC0YN26An/2bxbyRljXEP92hPqt2HWtKROZYEe6Jec67k5g7Qb4hKyfIoGu4
	 TDIbKcUTC+A6wohB7Y6Mt8IcygvB3AeQ17QKSPd+Yz01dyLOsR8y2FKlWnpGkQRBmANPB
	 bxD1Lq3Cm9MfudoIGbO24913fMdGS4xspLnSXl1sNJzwhCXxSTeMwyYe30/3tJu2Gf4rz
	 31Ww2W5EpEFfV17qQZzxGCCioi4zOrMb/eKKRk+83+oJt3dtpkqijld8MCFw5gS7/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QY5J0o90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A8E606A68C;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QY5J0o90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05B61F00936;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=yrr9kkuSnsheOItCk9wd5ZgUOsIbcUZsN82AA5PcSzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QY5J0o90xhktOlyHMmfRt0uiEXZZ+hi1xm1TO4KTugaa71S3/uQgDaOR+Au5lOsSt
	 IW1A+wizk60HsEcM7CluwIy0YTS3XFeslKEA7daCILVRz6ebM3yScNc3rhijQB3qw7
	 1olSckcDCJLLVuRRT2G2lNWSXehVVl8NKDzqFgVDGznpe77dIZSlQz+mPOo9Hc510z
	 rcyXEURtzqZKHCv+Tk2CsNEaFny+kRV0iTjKySVpToiktVZxgQ+ZPG/jBiu+JxBme4
	 tI58PgCCKcDx3uu9pMmGmpICvRNHbeDuqjrQh9waUkQ1V3G9ORHlv4+k3BYTf74jdt
	 rxUxqfwf4+3CA==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Guenter Roeck <linux@roeck-us.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, linux-watchdog@vger.kernel.org, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] watchdog: keembay: init wdd before requesting the IRQs
Message-ID: <20261214-musical-skua-of-abracadabra-d50aae@quoll>
References: <20261214082859.2496930-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082859.2496930-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:28:59 +0800, Yuanfu Xie wrote:
> keembay_wdt_probe() installs keembay_wdt_th_isr() and
> keembay_wdt_to_isr() with devm_request_irq() before
> watchdog_set_drvdata() and the wdt->wdd field setup, so a threshold
> interrupt left pending by the bootloader reaches the handler with an
> all-zero watchdog_device.  The handler calls
> keembay_wdt_set_pretimeout(), which gets NULL from
> watchdog_get_drvdata() and dereferences wdt->base through
> keembay_wdt_writel().
> 
> Move the wdd initialization and watchdog_set_drvdata() ahead of the
> IRQ requests.
> 
> Fixes: fa0f8d51e90d ("watchdog: Add watchdog driver for Intel Keembay Soc")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested with the AArch64 cross toolchain (gcc 13, defconfig +
> COMPILE_TEST with KEEMBAY_WATCHDOG=m) in default and W=1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> Keem Bay hardware was not possible.  checkpatch --strict is clean.
> 
>  drivers/watchdog/keembay_wdt.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




