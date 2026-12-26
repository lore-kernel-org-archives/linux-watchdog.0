Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297222;
	b=GkNUo4xtZHbsS8hpSGMm2ZTytn4O2GRIsOvUctN3PyuWSQoo7PFDwuk1xVKylZLa8ZVX
	 SyiZJbAEv4kil1EVcyu18m4G8aQbLVXTU747T/8GssSZyuxAMOGxXDic7wfJJuETO75mA
	 tCqZt38piJTgeNeGPbzqJHB1AFL/TeOKYERxufOjtBOjCi1Wr+zpAFApp4bt7K94GXwzu
	 Lf/roKBgwNPhtRqE37iL+OEFdAr1GXQg+O5mQ34Dke2sULU1bARjurQrw3yWzQzOC0y1I
	 vVhIc46030yQOYoydvGjlgRarard1ddASw4ZkhA+CQiXMRJtbm3tE/qvd+XeL5AWarw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aRklRc0lmppBA0Jp6Q2EoyJ+mEqSMhwlGA41w5B+HHM=;
	b=RcTR4dVGGdVy1N5hZ9hhletw2znUMa266l6M61s1JmfUFussZ/Z7iL8EWhJ9IsKOHnW3
	 m/Ysl7eX+gF7aHCgEt8Kb4zLMkrIRAUBT9KjvB6W/Fc2gnXdIARZvem5cfSp1v6aFCuF+
	 vZH49bKeeJ0Dmi9ss8pVGTA8tva0VYVYrReb4jMLReDBVi8sG/GZJdlchjqOO5ury8rSN
	 d4OsEQIc3TVvWKMEgjzcHgNYJYuzZgkN7Gg4noPGflGJbYBzwUhO8M7gcxBPFr1MC3vXk
	 ehs3OCA6b0l9HZrfYuBwUGaz9ymHtE/rI+1MsMxMZ2tYVelEVqtmkC72oIvOSYa2Msg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atndoRQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C8B606A31A;
	Sat, 26 Dec 2026 15:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atndoRQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1F21F000D9;
	Sat, 26 Dec 2026 15:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798297221;
	bh=aRklRc0lmppBA0Jp6Q2EoyJ+mEqSMhwlGA41w5B+HHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=atndoRQFWqMigLkfH6GYs8l3gm5tzKo6JHeadUE90dApuPG+u6eKKJLlHU+K/SWJs
	 idpW40rdSf7cnVp05Z35ftxnJ35GnJjRfN91z1KPrYJ7subKVWk9H0yKYx1cxuv7v+
	 t37mAYwfpmCPvPXMU15Mo3QIZWiWJ6orT2prcaDeJrse5TptyumvedlWbhiGjdfGbT
	 Twe8RN4qsbOQeKYOOmj9uhk+GKq/gz9EQTtkO/m8j5wltV+TkIi7axsJ5Crr3+jIia
	 KZBkUGnW8iWYHTVpvvOpvwDleJkqm0U+8dtG48YHidnFUwCXxFzFRvuFMG+1h8bI8U
	 5mRj8Sk2Vj9Pg==
Message-ID: <sashiko-outbox-289055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] arm64: dts: mstar: add the M7642 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226145004.5-5-emfox@debian.org>
References: <20261226145004.5-1-emfox@debian.org>
 <20261226145004.5-5-emfox@debian.org>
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
Date: Sat, 26 Dec 2026 15:00:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] MAINTAINERS: missing mstar/Makefile coverage and dangling board
  DTS pattern
- [Low] MAINTAINERS: ARM/MSTAR M7642 section placed out of alphabetical
  order
--

commit 95a29a6e27bb602923c9564328fb0d60c3955a79
Author: Emfox Zhou <emfox@debian.org>

arm64: dts: mstar: add the M7642 SoC

This commit adds the ARCH_MSTAR Kconfig option, the base device tree for
the MStar M7642 SoC, the new mstar dts Makefile, and a MAINTAINERS entry.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 108f16c465a42..cd359b1797ce3 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3340,6 +3340,13 @@ F:	drivers/watchdog/msc313e_wdt.c
>  F:	include/dt-bindings/clock/mstar-*
>  F:	include/dt-bindings/gpio/msc313-gpio.h
> =20
> +ARM/MSTAR M7642 TV SoC SUPPORT

[Severity: Low]
Should this section be placed before "ARM/MStar/Sigmastar Armv7 SoC support"
to preserve alphabetical order?  scripts/parse-maintainers.pl sorts section
headers by case-insensitive ASCII, where space sorts before slash.

> +M:	Emfox Zhou <emfox@debian.org>
> +L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
> +S:	Maintained
> +F:	arch/arm64/boot/dts/mstar/m7642-ffalcon-65s*
> +F:	arch/arm64/boot/dts/mstar/m7642.dtsi

[Severity: Low]
Should these F: patterns also cover arch/arm64/boot/dts/mstar/Makefile?
Because the ARM64 PORT entry excludes arch/arm64/boot/dts/, the new Makefile
is left without a maintainer even after the rest of the series.

Also, arch/arm64/boot/dts/mstar/m7642-ffalcon-65s* matches no files at this
commit, which triggers a warning from scripts/get_maintainer.pl
--self-test=3Dpatterns until commit "arm64: dts: mstar: add the FFALCON 65S=
535D
Pro" adds the board dts.  Using F: arch/arm64/boot/dts/mstar/ would cover t=
he
Makefile and avoid the unmatched pattern here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226145004.5-1-=
emfox@debian.org?part=3D4
