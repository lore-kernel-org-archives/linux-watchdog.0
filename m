Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661361;
	b=5ZRxGeGrfCVQ2jsPa182Xda9MfRwDh0F8ERwNcDAUjgjelT/UiJ3QBklGOQu0zayJMu+
	 DHm5aNAhTtWtImsRGgMc/XsrFPkMKDCFI/sfesJaYsKb964yBIMKF4BIkZUeFcH7jxD9h
	 5L6C7L8cJRpixtslIEjaIz8Annar05/1fQDHfcWFp1iAQ/Al4LSWxGQm3m13lpXdyfShC
	 30Cn4y/FTONc+HaM2YDc52iOcHlbUuC5v1NsTgBVlAU20822ZoluOVDRTqa9CAfS/RZ0/
	 nx1NKy6DCD9htpUftmeI8kF/Gl59lUJbq7AlfwJHuNBDa34xC6VeV9cd/jhpned05PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/BS0vCqWnCCiryKXXtQTPvvkLAUpWRkwLYJ4mUftLtc=;
	b=nb/8QDft6vR0mB9ih5VUCoFFj8U86egUQXQv/uaDCyzjW0yeGoJiFcwI5xG6ib/8+Ks+
	 mgwQ2xe35NBuS2fs6jTBiZoGRtvYn55/PTolVzPSv28WYUCY+yD7P953UwKaKlOnNQGO4
	 p5M6cFyRUFjAXIXuOtxC2f3zP1BV/kNFy57tukG9CwiJARrgGcVmLfVP0zz0qIVYWjN5R
	 peE5ay09vq46x3gA5MfsEG6dtVhc4EdAde+WOor9ksaiXs4Pwz8UZpjYrkjzxVYDD0dai
	 5ePG+uR3TC1zKoodtHOp3H/ctnF3ztBHZaCfSbeQB1zC+kD1/15rHfS/aZ3G+4WJQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZG5mPG6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FAC606A31F;
	Wed, 30 Dec 2026 20:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZG5mPG6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6F431F000DA;
	Wed, 30 Dec 2026 20:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661361;
	bh=/BS0vCqWnCCiryKXXtQTPvvkLAUpWRkwLYJ4mUftLtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZG5mPG6rJvGyEXnnudRM7Ee84ZW4RkPLtk8y6/K1exTG9l7LYXainWupus4Dxm1ZN
	 OZbX9cDwZZCdPI/kLp0cBJuTYAiJ2XS00uhP1oDaMnTImOPjuOMBBAfaIVnKGryQna
	 psbkLKT0NVcuDjWnmlAasjlEehXddSL/w3u7WeAxTCIKuXknmU7g+4C5vzym/vGsXD
	 hXtm+wx2gz2QLloCM0A+tR8k9WzpykpeWINGX/S88b75L2e7myM/fC4XTSl8llNYQ4
	 ZimekRalJQhP/biP/kouise93q/vd8fpoJD8nVWdpD+bLJw45tkNfv103dXVA0PVao
	 7rPAulOO+1H5Q==
Message-ID: <sashiko-outbox-293273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] hwmon: Add driver for the Hasivo switch management
 MCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: mfd@lists.linux.dev, linux-watchdog@vger.kernel.org, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261230200308.1903379-6-github@szelinsky.de>
References: <20261230200308.1903379-1-github@szelinsky.de>
 <20261230200308.1903379-6-github@szelinsky.de>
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
Date: Wed, 30 Dec 2026 20:09:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: hasivo-mcu-hwmon: unused array_size.h and indirect
  bitops.h includes
--

commit 07aa81876be986d3327d5a729d68796425952b2b
Author: Carlo Szelinsky <github@szelinsky.de>

hwmon: Add driver for the Hasivo switch management MCU

This commit adds a hwmon driver for the management MCU on Hasivo Ethernet
switches, exposing board temperature sensors and manual or automatic fan
control along with documentation, Kconfig, Makefile, and MAINTAINERS
entries.

> diff --git a/drivers/hwmon/hasivo-mcu-hwmon.c b/drivers/hwmon/hasivo-mcu-=
hwmon.c
> new file mode 100644
> index 0000000000000..c8707c8925fe3
> --- /dev/null
> +++ b/drivers/hwmon/hasivo-mcu-hwmon.c
> @@ -0,0 +1,390 @@

[ ... ]

> +#include <linux/array_size.h>
> +#include <linux/bitops.h>

[Severity: Low]
Are linux/array_size.h and linux/bitops.h needed here?  ARRAY_SIZE() is not
used in this file, and the only bit macros used are BIT() and GENMASK(),
which come directly from linux/bits.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230200308.1903=
379-1-github@szelinsky.de?part=3D5
