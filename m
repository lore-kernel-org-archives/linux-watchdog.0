Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904350;
	b=BdxSsll4HJLNnSOjvaGV3Urq3hNnUa00Dg1MhbyXI9m6rdVLFSF9MBrqZyt4DWxhdShF
	 /y0iXxbqF7lrFT/jXXDqXDwCub8ETA4okv3x8Itn887exj6ZcQ/rShD+vdErzSXD+JQb5
	 qBcu/mwuIWWzYZMd3OhS8rUa5HqxtdcSzwMeG8WWGjvxIhQPrd8GsNglZuQNjOco5gaNW
	 WGMvllKLDepQtHYvE+2DK4X6YqZ+G50Bw6tlg91FNUjLuJxUZOt88N41hiy4tISWnnKnz
	 Oq4yzgxCibt1y/I9IGy8RYG7RwjAIS4sJBxj00bRM7Dbh9VX4BEGcVyaPB0+JG3jzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IxZDGwz67s6EORsJ23t4Zby1un7+2ZcxmkWI/eGh+8k=;
	b=B3cljGJ8ew7MTyUJVuzRrwSU1HBaihoaC1Aa3wnyi2pkb3oJnJFdAhyoz5O/mm+cztp0
	 6UstJEdvUujdhCi6unWpd+w6o5JJBWyzeqMZpSzkTG+w3TzwMYi8qLFHJiqLT36TyT3pl
	 3TvZtHvT1oQDC5/M1jM6Mjrq6jJw5ABLcyQEsm7DBBbQ8xgLQ9WDpdUPYxRdiEEfuXjfU
	 XBR9uNQKdfsmxye+I429/nIdjwS9pb6qELoGSPGeoJsfBUVx1BHY7+/UnbZZSYzQ2lhS1
	 XGqhhb5d/nDRWnkveLmde9zqp54g5xhi4FFq+NxnusHJ/kAey+gtQUjNwlYIe5lJR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUACvua+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA713606A31A;
	Thu, 10 Dec 2026 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUACvua+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57BBE1F0092B;
	Thu, 10 Dec 2026 12:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904350;
	bh=IxZDGwz67s6EORsJ23t4Zby1un7+2ZcxmkWI/eGh+8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HUACvua+WNg7+xiosZEmQoRpmuZwaM/Mw12bSNI7DbnJ+uCQUwKtUS7VADWPaCStT
	 DpWehrjC7aiaMl98C3DAgFq0eN1GGPxiXcvJakfl9bnZ5mkzM6u929soG7daIZmsUW
	 9ZSdHTDUFTKa7BMc8KM1ICKIM1WA58rj9qTZr2/tDn4rJpzgxo9/VWRRKGvP1NgWbp
	 T2BtIM7fdLl0e5S20iH/yiuG3VfR7iyau//X8CkU3zZohW3xIy3M+EfcZTczNku5vr
	 52gy1GGt0wbP1vA/c2kBia6irZ8Enpjxf2y6JC99UoDezd09nSg4YnL9DG3zy+PbMC
	 cP9S9BOsT8w7A==
Message-ID: <sashiko-outbox-260983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: msc313e: add support for the M7642
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210115236.7-3-emfox@debian.org>
References: <20261210115236.7-1-emfox@debian.org>
 <20261210115236.7-3-emfox@debian.org>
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
Date: Thu, 10 Dec 2026 12:05:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] watchdog: msc313e: Kconfig depends on undefined ARCH_MSTAR
  symbol
- [Low] watchdog: msc313e: re-introduces obsolete __MODULE_STRING()
  macro
--

commit bd8fd3c00b15193fc38d07b825b33255278e0bb8
Author: Emfox Zhou <emfox@debian.org>

watchdog: msc313e: add support for the M7642

This commit adds the mstar,m7642-wdt compatible string to the MSC313e
watchdog driver, updates its Kconfig dependency, adds a nowayout module
parameter, and generalizes the driver's identity and description strings.

> diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
> index 9123f72b2fae6..c56bba8d8329d 100644
> --- a/drivers/watchdog/Kconfig
> +++ b/drivers/watchdog/Kconfig
> @@ -1150,7 +1150,7 @@ config VISCONTI_WATCHDOG
> =20
>  config MSC313E_WATCHDOG
>  	tristate "MStar MSC313e watchdog"
> -	depends on ARCH_MSTARV7 || COMPILE_TEST
> +	depends on ARCH_MSTARV7 || ARCH_MSTAR || COMPILE_TEST
>  	select WATCHDOG_CORE
>  	help
>  	  Say Y here to include support for the Watchdog timer embedded

[Severity: High]
Is ARCH_MSTAR defined anywhere in Kconfig?  In Kconfig an undefined symbol
evaluates to n, so MSC313E_WATCHDOG still cannot be selected on arm64
without COMPILE_TEST, and scripts/checkkconfigsymbols.py will flag it.

arch/arm64/Kconfig.platforms defines ARCH_MEDIATEK rather than ARCH_MSTAR,
and drivers/irqchip/Kconfig (MST_IRQ) uses ARCH_MEDIATEK || ARCH_MSTARV7
|| COMPILE_TEST for shared MStar/MediaTek blocks.  Should this depend on
ARCH_MEDIATEK instead?

> diff --git a/drivers/watchdog/msc313e_wdt.c b/drivers/watchdog/msc313e_wd=
t.c
> index a88825a170346..053ba896af9f0 100644
> --- a/drivers/watchdog/msc313e_wdt.c
> +++ b/drivers/watchdog/msc313e_wdt.c
> @@ -100,8 +100,13 @@ static int msc313e_wdt_settimeout(struct watchdog_de=
vice *wdev, unsigned int new
>  	return 0;
>  }
> =20
> +static bool nowayout =3D WATCHDOG_NOWAYOUT;
> +module_param(nowayout, bool, 0);
> +MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started (def=
ault=3D"
> +		 __MODULE_STRING(WATCHDOG_NOWAYOUT) ")");

[Severity: Low]
Should this use __stringify(WATCHDOG_NOWAYOUT) instead of __MODULE_STRING()?
Commit b152ca999c5f ("watchdog: Replace __MODULE_STRING() with __stringify(=
)")
converted all watchdog drivers because __MODULE_STRING() is marked obsolete
in include/linux/module.h and slated for removal, leaving this its sole use=
r.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115236.7-1-=
emfox@debian.org?part=3D2
