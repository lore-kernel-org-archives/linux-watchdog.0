Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242165;
	b=NrMAOAYUaXFU1hF19pYIZSzWA7dxyiH7KRRCzw42U1UCnWcdrVzZT9edkWeEz5cbcVzb
	 yte3Yy//S6lLvHx8YEl1++sRc8RXxjRDV3E1mQSzB0w5M7zf0V0jXwrHEeRwG/rrCXqG5
	 XModfL2npRfmX3Q3Jd7nSMZjzUWyKvCJ0klO+ZsfBZ6rSun0jBjJ68e+jaKoJJ5EsrmaU
	 r4T//RNypnO0ugBvReLlotQ/rBG1TMahCFe9LBFeKlUzFTQeMbD2YollHaYDIK4EgC177
	 fNqhAPJnzVTaMvwu8WvFb/j9ozq/zTRCLDmGoWra8AOcfF9z78yKC6aeauKc0HnrTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PSn5Px5K28bBllZakfJ7tG9YU/qb94YpTP0hogDU1Q4=;
	b=etC1EdC9HQuAqcGH0W3S3GWxewWiF/TW07Tr/Nn/225V56OEbb6hKuvz9axS2HtiDNbg
	 A0vKn9wpi5bxgzQCmxNXDqGjhx/k3qDw21cfI3DPNB7fQKXfwBtU7fUhn763EVeBhsaPQ
	 L3s04srR+9pcvE4t5yUzbocbkAFDCS/utxxHY32TAYFwy6zXFK6Pe0rbJreOR64Oiw6tV
	 flZtnIgWosJII2OkNs5pYerUuJvAbeyVQzWow5yP1YM6VhNyXgpqxWCezyTQUHJRJ8sbU
	 6OZJFh0mzVWHZkmtTVMeYHcDWL5AoNrQIfS9DidOl0KcLmta2OrUzjCCPNjEIpFqFAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUmovW6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1728606A31D
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 09:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUmovW6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A87B1F00936;
	Mon, 14 Dec 2026 09:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242165;
	bh=PSn5Px5K28bBllZakfJ7tG9YU/qb94YpTP0hogDU1Q4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lUmovW6FeffAIPQvEbw2o/CTs0ybPL/ew4gL+Cv80fV3ixQCicscq7t5Mzfj6ksjX
	 mCMQHwiIYgqKSzvQs/pDFeji5hvsGB/fm+T61ADzcjv43xXUt5yKiWOIDqfz3lGwr7
	 wX3jJTehu23hbGGm4CTdmLdMB1em7C8FvkaV6LzoaWny+bC7TeV+XXF5/bL8pYE/TO
	 UIYOoPQ/0MHWBR0PnODNYUxpN1zcaHC9HhltGmHbed597CUycBHKTdxUANguBNfcV4
	 EVbTrwt1kaq+CH6Gh751QQGORQbdEVVLnVlpLstkpb5cV7KPNAw9l8NZib/jIWhgwV
	 XMiHiVDvL8nvA==
Message-ID: <sashiko-outbox-268241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: octeon-wdt: fix the period on CN30XX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, linux-watchdog@vger.kernel.org
In-Reply-To: <20261214093753.18153-1-kaloz@kernel.org>
References: <20261214093753.18153-1-kaloz@kernel.org>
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
Date: Mon, 14 Dec 2026 09:56:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] watchdog: octeon-wdt: wrong 0x80 divisor for CN30XX in
  octeon_wdt_init()
--

commit 09bd9c5734a2fe492feb33e689344f6fd0d2edf3
Author: Imre Kaloz <kaloz@kernel.org>

watchdog: octeon-wdt: fix the period on CN30XX

This commit sets the watchdog clock divisor to 0x80 for OCTEON CN30XX
models in octeon_wdt_init().

> diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon=
-wdt-main.c
> index d29a638998475..930c4a2180933 100644
> --- a/drivers/watchdog/octeon-wdt-main.c
> +++ b/drivers/watchdog/octeon-wdt-main.c
> @@ -538,6 +538,8 @@ static int __init octeon_wdt_init(void)
>  		divisor =3D 0x200;
>  	else if (OCTEON_IS_MODEL(OCTEON_CN78XX))
>  		divisor =3D 0x400;
> +	else if (OCTEON_IS_MODEL(OCTEON_CN30XX))
> +		divisor =3D 0x80;
>  	else
>  		divisor =3D 0x100;

[Severity: High]
Is 0x80 the right watchdog divisor for CN30XX?

CN30XX uses the standard CIU1 watchdog block (CVMX_CIU_WDOGX()) driven by
the unscaled core clock from prom_init(), where the 24-bit counter
decrements every 256 (0x100) cycles like other CIU1 models.  Only CIU2
(CN68XX) and CIU3 (CN78XX) changed the prescaler to 0x200 and 0x400.

Halving divisor to 0x80 doubles timeout_cnt in octeon_wdt_init() and
octeon_wdt_calc_parameters(), so the watchdog fires at twice the
configured timeout (e.g., 120 seconds instead of 60).  On 500 MHz CN30XX
parts it also reduces max_timeout_sec from 5 to 4, giving an 8s period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093753.1815=
3-1-kaloz@kernel.org?part=3D1
