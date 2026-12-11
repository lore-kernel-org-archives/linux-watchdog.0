Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970882;
	b=rwnDLJDbUsrL9mgjYgv5Ppf2c/ZVTbdnpoQIAUOjAyYVIyaWKX44qvUWgMddJlTL2TAI
	 XUHpaiHZ3xO+MbDKQXqfASVwic9QfeloO/J+jqdjKkISA5mGQ9UQ7OKU+QzX6RBkietId
	 HnYJTeKLGKo84235oMkWllhX9zM/qwPKBQ+DPKZ2c8gZ3yLz+ZgaRo9NSpAnyeqznwL25
	 PWEh07zkjifaegcarXkkCbh+oPpBwk0MUUOKcLHrfTAoPt6OgWstXfN+9c3MFZ/eUSUH3
	 aw82eJmd0NJrUJGgtC5buvz2bBTRrAtkDJT8fW4F/PjvktPDOCpn4zyRtcg9f8Zuwpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=obShz4oGJwQyTnpDD3BgjWHC6kSxdYMOlx0kvJ5a6EQ=;
	b=N2BPM9TssTiAXGNPauxQAZQM8KJXGMYaWSS2T6vvXrWkoeoSpTK8OYsENOvUGbVm0kau
	 i3Jz+IQysxUdaIefYLfsuU4Mm4pRwgSsyGVR0148LtACrbSAPfO7LWNpEY0k4Gn5x1KYc
	 xkI6+GD7sPIoygpY/UAOF2RXLDhSijIsI/nXW0+rISkJASY6nYj5y+BUW67PCgjX5ASMb
	 Jqov4WK5nJ2NO7ouAHFtPF3AqWIFHoXxR6dd3JEJgE9opR3DDKps89PrCkAwL5I9ABbyt
	 K/+1+bKQTNF1+azXxetO+LF32BJ3b+jYkPTAvP2+f0ZXtGEadZ17fWP9HxUjmD/WoSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU2+r14j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C05A606A32E
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU2+r14j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC0F1F0093B;
	Fri, 11 Dec 2026 06:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970882;
	bh=obShz4oGJwQyTnpDD3BgjWHC6kSxdYMOlx0kvJ5a6EQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lU2+r14jyGRCVd04stLw3Lzq50zxz7DkkkQBPphbSgMt1Hr5aC036nGJd2XiIR42Z
	 l10lzmXyVKXQSmLhmYQMRbDoiU29lq/HqhQBPoTBlqmWfepwuKKxLm4HmcofUPlNXS
	 JvAfaJ6FfIX6Xr8V5fDhvSQVC8WowO7uf2LtNd6JLJKc+sVpC50uRkBZMuVmgJ+e+4
	 D40SqWZS3e8Bf3GCEOLD2WdJozKTEjTFKN6N6ZTn9Uil4Y27d2M8/Y0eaLtZi+djMx
	 52T985lQ9Rosi6KIlbVI+fO41p1dJ0Uvo3nYXDcOmL/caRmZSrlm1N3rLhM8JQ75Bq
	 4/x+utQ04cCqg==
Message-ID: <sashiko-outbox-262708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/5] watchdog: orion: clear pending timer events when
 stopping on Armada
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211061836.888341-2-rosenp@gmail.com>
References: <20261211061836.888341-1-rosenp@gmail.com>
 <20261211061836.888341-2-rosenp@gmail.com>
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
Date: Fri, 11 Dec 2026 06:34:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: orion: armada stop clears TIMER1 status before
  TIMER1 is disabled
--

commit df1a663de9031eca7778b32afc223ed7208ffe49
Author: Rosen Penev <rosenp@gmail.com>

watchdog: orion: clear pending timer events when stopping on Armada

This commit clears WDT_A370_EXPIRED and TIMER1_STATUS_BIT in
TIMER_A370_STATUS when stopping the watchdog in armada375_stop() and
armada370_stop().

> diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
> index 3417e22d71e29..dacd29b43fc86 100644
> --- a/drivers/watchdog/orion_wdt.c
> +++ b/drivers/watchdog/orion_wdt.c
> @@ -310,6 +310,10 @@ static int armada375_stop(struct watchdog_device *wd=
t_dev)
>  		mask |=3D TIMER1_ENABLE_BIT;
>  	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
> =20
> +	/* Don't leave an expiry or pretimeout event pending */
> +	atomic_io_modify(dev->reg + TIMER_A370_STATUS,
> +			 WDT_A370_EXPIRED | TIMER1_STATUS_BIT, 0);
> +
>  	return 0;
>  }
> =20
> @@ -329,6 +333,10 @@ static int armada370_stop(struct watchdog_device *wd=
t_dev)
>  		mask |=3D TIMER1_ENABLE_BIT;
>  	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
> =20
> +	/* Don't leave an expiry or pretimeout event pending */
> +	atomic_io_modify(dev->reg + TIMER_A370_STATUS,
> +			 WDT_A370_EXPIRED | TIMER1_STATUS_BIT, 0);
> +
>  	return 0;
>  }

[Severity: Medium]
Can TIMER1 still be running here during orion_wdt_probe()?

In orion_wdt_probe(), orion_wdt_stop() runs before
platform_get_irq_optional(pdev, 1) sets WDIOF_PRETIMEOUT, so both
armada375_stop() and armada370_stop() skip TIMER1_ENABLE_BIT on initial
probe and clear TIMER1_STATUS_BIT while TIMER1 may still be enabled.

If a bootloader or prior user left TIMER1 running while the watchdog was
disabled, it can expire again after orion_wdt_pre_irq() is requested,
causing a spurious pretimeout or a panic under the panic governor.

Unconditionally clearing TIMER1_STATUS_BIT also touches it on platforms
without a pretimeout interrupt, unlike TIMER1_ENABLE_BIT above.

Querying the pretimeout IRQ and setting WDIOF_PRETIMEOUT before calling
orion_wdt_stop() (while still requesting the IRQ afterward) would let both
stop paths disable TIMER1 before clearing its status and gate both bits on
WDIOF_PRETIMEOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211061836.8883=
41-1-rosenp@gmail.com?part=3D1
