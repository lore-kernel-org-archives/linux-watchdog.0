Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874767;
	b=r2sqJ1rFnUMO5YA61dytti0Dm3Wmbqjvc9ZBAheuNosk+8Pmx79WXwMlIEqCVSCStBLA
	 +qYBOYFZMeekPaCkNOxz8iUDNRpFXDX+Bj6idwj5jWLWL6iHejQ6WY1UD2Kl0iCK6noFz
	 y+Kzhdr1wC/knFp2AwHRuIvLjEKjuAZKF70T02Zoc02bMY91f09sySdylj1KaQYpCgOC8
	 xB0RV7lvZwqK3Q97L7NIE+iLnAP2oAx9xMX2Pzxhh2ObQO9iQA9HVOS+2UveP3QxFdcux
	 p713jxpgTpTVI0NMWlB+vGakKP/lw7yIUFQG480koAgF/VzEn2MxKQkqca1Xa8uqIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5WAvwoKLqCDOIPlOyDkPSqLkQ0oeyeFwgmwaMgDnnjs=;
	b=EuTgikh4M60G779UXSh6eWknjoV2tctdY+43fasHugIPW+ibtQb4cxKASAV+PxMfcbqh
	 inf5k0UmJPsZ6wQPJPWQ6Rg2q6XwsgIi879AQdSRgLTcfcRAJw6F5SjTe26MQa48LCCjD
	 sc+hJKkuXN12F3KaEhheKCCS3pxpGSbENtXTieZSduQNGJlp9y0ygaPx6jI617r2RQFKg
	 iJROr861tzBbwL7nvH5OCAIvUqV5FhERpLRpHOKq8KAolBaqCBMG1v/2dO9Qc+wdB6MA2
	 LnSdZ6Dijy5VfNf+4CA3att7QTIdQBZ6R2fAdQhKRVf8BmIS5jIGvWtxGhDcy6iDN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpqjiPFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21764606A31A
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 03:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpqjiPFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6026F1F0092B;
	Thu, 10 Dec 2026 03:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874766;
	bh=5WAvwoKLqCDOIPlOyDkPSqLkQ0oeyeFwgmwaMgDnnjs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EpqjiPFBPBUq0EQiiFIiC7qRJF0xYx4D+P9vrUGHWjggnQGPrxCsOasLvhweb68TZ
	 nuHV9vqgnIU7RD9c2KrfObO+dK+eD4mgRwdiHHlQCzwmyo1eQsnC95az0IGl/4imU2
	 sb3gWTSKqSkG109/19e9AFKlUg/4vJDBhYDiyVy8m1IY3aMG4GcH66noDJ6PwMcw4Y
	 +j3UiJfrEwctJ2Gxz+SAny1soz+n4SsXcnZr+ERveh/ZW4VdUivg9auJE0kxuY0Vc0
	 aNCpyIuKDgcZmbb/yxgGi3AzUw3kwVsI5pf14Xretz3+0PNp3kGmXfphWciNrNo1yQ
	 5sC1vz1LE5zDA==
Message-ID: <sashiko-outbox-260113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] watchdog: ath79_wdt: convert to the watchdog
 core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261210032653.175241-3-rosenp@gmail.com>
References: <20261210032653.175241-1-rosenp@gmail.com>
 <20261210032653.175241-3-rosenp@gmail.com>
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
Date: Thu, 10 Dec 2026 03:52:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] watchdog: ath79_wdt_probe() unconditionally pings
  boot-enabled watchdog
- [Low] watchdog: redundant ath79_wdt_set_timeout() skips pretimeout
  invalidation
--

commit c8ead65afb6cff991d31de86d5d70924e415be0b
Author: Rosen Penev <rosenp@gmail.com>

watchdog: ath79_wdt: convert to the watchdog core

This commit converts the ath79_wdt driver from a standalone miscdevice with
global state to the watchdog core framework with per-device state.

> diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.c
> index 3c04fcd96beb8..4c73d32bf3b3e 100644
> --- a/drivers/watchdog/ath79_wdt.c
> +++ b/drivers/watchdog/ath79_wdt.c

[ ... ]

> +static int ath79_wdt_set_timeout(struct watchdog_device *wdd,
> +				 unsigned int new_timeout)
>  {
> -	if (len) {
> -		if (!nowayout) {
> -			size_t i;
> -
> -			clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
> -
> -			for (i =3D 0; i !=3D len; i++) {
> -				char c;
> -
> -				if (get_user(c, data + i))
> -					return -EFAULT;
> +	wdd->timeout =3D new_timeout;
> =20
> -				if (c =3D=3D 'V')
> -					set_bit(WDT_FLAGS_EXPECT_CLOSE,
> -						&wdt_flags);
> -			}
> -		}
> -
> -		ath79_wdt_keepalive();
> -	}
> -
> -	return len;
> +	return ath79_wdt_ping(wdd);
>  }

[ ... ]

> +static const struct watchdog_ops ath79_wdt_ops =3D {
>  	.owner		=3D THIS_MODULE,
> -	.write		=3D ath79_wdt_write,
> -	.unlocked_ioctl	=3D ath79_wdt_ioctl,
> -	.compat_ioctl	=3D compat_ptr_ioctl,
> -	.open		=3D ath79_wdt_open,
> -	.release	=3D ath79_wdt_release,
> -};
> -
> -static struct miscdevice ath79_wdt_miscdev =3D {
> -	.minor =3D WATCHDOG_MINOR,
> -	.name =3D "watchdog",
> -	.fops =3D &ath79_wdt_fops,
> +	.start		=3D ath79_wdt_start,
> +	.stop		=3D ath79_wdt_stop,
> +	.ping		=3D ath79_wdt_ping,
> +	.set_timeout	=3D ath79_wdt_set_timeout,
>  };

[Severity: Low]
Does ath79_wdt_ops need a .set_timeout callback?

When wdd->ops->set_timeout is set, watchdog_set_timeout() skips clearing
wdd->pretimeout when wdd->pretimeout >=3D wdd->timeout.  Under
CONFIG_WATCHDOG_HRTIMER_PRETIMEOUT, lowering the timeout leaves a stale
pretimeout in UAPI reads and silently re-arms it if timeout is raised.

WDIOC_SETTIMEOUT also calls watchdog_ping() immediately afterward, so
this duplicates the WDOG_REG_TIMER write.  Omitting .set_timeout while
keeping WDIOF_SETTIMEOUT lets the core update wdd->timeout, clear
out-of-range pretimeouts, and ping once.

[ ... ]

> +	if ((ctrl & WDOG_CTRL_ACTION_MASK) =3D=3D WDOG_CTRL_ACTION_FCR) {
> +		/* reload the timer with our timeout and let the core ping it */
> +		ath79_wdt_ping(&wdt->wdd);
> +		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
>  	}

[Severity: Medium]
Should ath79_wdt_probe() skip calling ath79_wdt_ping() here?

With CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED=3Dn or
watchdog.handle_boot_enabled=3D0, this overwrites the bootloader's
WDOG_REG_TIMER countdown with the 15 s default.  If the bootloader armed
a longer countdown for userspace startup, this can trigger an early reset.

WDOG_REG_TIMER is also modified even if devm_watchdog_register_device()
later fails.  watchdog_cdev_register() already schedules an immediate
ping when handle_boot_enabled is set and leaves the timer alone
otherwise, so setting WDOG_HW_RUNNING without pinging should be enough.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032653.1752=
41-1-rosenp@gmail.com?part=3D2
