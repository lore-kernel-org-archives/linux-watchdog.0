Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489049;
	b=Os45WOyUy9Ao0EqWDCl4/PIsw1pa4ntx06NM6Fxd3AuVHMYwZdmSUwwCsVz0wWJ19Jn2
	 fCNkyVrD+7ImeGEPIh2NXFaZ9QiRKYDIurhXpa7dPgeENuQoD8EDp4vBn+gP7WyAVUq2s
	 HyembQOtVb/bMyVuqmlxMh3l4GILURZzQ/4QeDnQ80nITvBzCvH0qz4vOwHaWgI0/XfZx
	 gqdgWWhquM3dKsKEv3CUjy0zytcE3czQ4gF4CAx18s/KBDSUMNgeaqRnUQ78r5t1U/Hxo
	 oRa+ZLiS7SH1eosk2vj6zoAUjZ+O7k5FETmTS3N5DTtm+Q9MhnLGxHJA1sWupZeG9JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Nw/HKiBc3sfoQbljTuN6zAst/Zj05CXOFG7L66vZNwY=;
	b=yzInmQrSSWr7+CLBg0MSBXvTwpDrRWEpDiTDyKU3NMtJHVaHoOjvTtVSq19SKCbnl6/R
	 yYS4hTh1pGNaAT/6es50+dMZVMkuIGQ7Pzg4KGqGQLMMq4J616bjisGorUdLnXviRpFet
	 3ml+Zk156NWoP578gYVK+Rjf6tuEy0nWNhjz/4e1G3xpoBLLHRGK4vii+YkbSwi9stweN
	 4DVxvAdFeB9MX0QcCKdLlfs188wNfBZXhdJYMe8UkXl8fQ0JYVsf9xQ0SNuOJGJbXNetG
	 wQKD5ZJgpksY2nN8gddj9N0jaURQrpL8PWUaqG/zffK7HZO3JbD0VvN8ZsxFXJPCBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T1/L3KLB";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91620606A332
	for <linux-watchdog@vger.kernel.org>; Sat,  5 Dec 2026 16:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91620606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1/L3KLB
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so22036405e9.1
        for <linux-watchdog@vger.kernel.org>; Sat, 05 Dec 2026 08:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489047; x=1797093847; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Nw/HKiBc3sfoQbljTuN6zAst/Zj05CXOFG7L66vZNwY=;
        b=T1/L3KLBZJupdGoYkljXDfDMKhCfT38FGUqSQR/3QX3tzMa4SBhgV3x9kwflzdibmr
         ANYTrDstIqcbYXtAIV2C9eJt0UKR06xO3OCgQRwxY9JvsRo+FPFhyQPiV7D8NaEyBiDi
         97ozrnaxewmv2CSH0CazWY7CLUCObQ5w1YYCfBQhOag8n/xxBdOCdI/S9pg3wU/+mNmp
         36JgVpYwv93VfSKDtaNOsjhDYOXGHaxJjEacBTJ0hbcm7ROn8jhGkzCVK1SP9xxx6vDk
         0au1cf7t6vD10N8YymFFJW7JDk5DXdW9YYjKSZa7U9K0cY/8oa+EP19722LXIRNAxtZC
         81XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489047; x=1797093847;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nw/HKiBc3sfoQbljTuN6zAst/Zj05CXOFG7L66vZNwY=;
        b=ty7wc8clzhH8dL9JQosDGuoIL40z3lvWPx/RSk/ftcMJXrZyc3MqKFqQaTYYSlAcQY
         0s6dT9KEiU8nL7+8XsbhKVpBZOvGNtY5cmkphQDetQaeX8t8LyKue0Cvk6awEvFyygOZ
         Ex8P7rgGaWvYowSN/F45BRui5bKNq9DIEzyN2GHfxwyJNJMj9XYxtDAEvGiI7OUPUnUH
         azUK570zpWsIHxWdKDWrXn7tZ9cWsO1vA1uSyWp8eT8AdeeGPwWHVoUWWAjxUlF06CRP
         9j+6w7XZ9wKc3V0UCZ/H9bTaSzPktnSjlgTfsxOy2u8mkU3n5yK6MQwX6YfvBZBOxeGU
         le6A==
X-Forwarded-Encrypted: i=1; AL+hErHGaPQd/lwlJzclYzRMJO8m/pBqEPvgCvMflbM4jfVru1Pr0TTIh0gLSPPK3D2wLneBt3/I/hEFrzX6xKNaag==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ECIdfXd+tCtVcM14h8+5hWMQj6ut06XPrsIziL7zUDbfPP2t0
	k4P99aXaoJritreJKHGZgJQl77Lboezp2Zot50y6rreZuTOKgxv+Pxi7qqU2JfJKUKU=
X-Gm-Gg: AZFdTZfrWXYJHtHXlcBrU3yM8b/6PE6niA3mCswt96JHqxPw+6wrgDo/mrsEXj0gp9X
	O95B5zNhrEEonI7/IDMzYU0prS2mHF5PECE9DV6/jIPl71fYM3D0EJgCAJ8yvOpW/7M8uAchUS2
	qS4ZTOrgCHDUHNvrtXo48tWR8SFryvljq8QOPcbYNB0Cdq77LMtMmci1OqIKMBGCjec5HgsB3uM
	/1pmeeJLlXnHmzmkLVZB6Q3eayUc/pB2gT0LdEUxzZVKZBob/n6+5wGZ4Q977HpXLe4m2Q0gz8h
	eNI5cDlZmuz+aGNMB+L2Wbop14lcftis2oSL6VROp+aHPl7fwRZgwJffgD79/LqiBqJCl33EJpV
	6pvoDSkLSmK5aS6BsZFvG1RQayFWE5XGvrCKHT8yS3BRccnyMFFpcYVeTcQesKgdu1YtkY/MnuL
	fARafID/l6Fm0JlZXlnRJh/I+wWPjVc2rkOHaSEgfy+1yr4xCpTV2rgrLtjLE1712bnoi+RMMkp
	NbLtPIL1XvNJ5TVDIMzNwV4DEhg6pBjBUwPReta8xzt4CkA/vxcNwAZmM6AtJ175P6GkqCUpfd4
	mprnGrw/N+yziaMGpQtiYdVDJdHb81dHIIvgk06rqPnMrIjfBQFg7jTMN5HF0M7SEOS/EMSwA+k
	XFA6L+YH6xx41pWrlWyRwILoSUYF7
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr117873085e9.3.1796489046769;
        Sat, 05 Dec 2026 08:44:06 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e3fsm12698313f8f.42.2026.12.05.08.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:44:06 -0800 (PST)
Message-ID: <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
Subject: Re: [PATCH 0/3] Add the Exynos7885 watchdog
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Wim Van Sebroeck
	 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar	 <alim.akhtar@samsung.com>, Umer
 Uddin <umer.uddin@mentallysanemainliners.org>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Date: Sat, 05 Dec 2026 17:44:05 +0100
In-Reply-To: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 18:48 +0100, Paul Menzel wrote:
> The Exynos7885 has the usual Samsung watchdog at 0x10060000,
> controlled
> through the PMU like on Exynos7, but with bit 24 in DISABLE_WDT,
> MASK_WDT_RESET and RST_STAT. Add the compatible, the driver variant
> and
> the SoC node (disabled).
>=20
> The values come from Samsung=E2=80=99s kernel source for the SM-T510 (Lin=
ux
> 4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c, which the
> SoC uses, with mask and reset status bit 24 [2], and the watchdog
> node
> of the SoC device tree [3].
>=20
> Patches 1 and 2 are for the watchdog tree, patch 3 for the Samsung
> SoC
> tree.
>=20
> Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with a
> board device tree that enables the node (not upstream yet =E2=80=93 it is
> meant
> to share a dtsi with the SM-T515, exynos7885-gta3xllte): the timer
> runs
> and is petted through /dev/watchdog, an unexpected close resets the
> SoC
> after the 60 s margin, and RST_STAT bit 24 shows the watchdog reset
> in
> the next boot. dt_binding_check, and dtbs_check of the Exynos7885
> boards with the node enabled, report nothing.
>=20
> I found no other work on this watchdog on the lists.
>=20
> Claude Code (claude-opus-5-5) helped with this series: it looked up
> the
> values in Samsung=E2=80=99s kernel source and device tree for the SM-T510=
,
> wrote the changes and commit messages, ran the checks, and ran the
> tests
> on the tablet. Each patch carries a note saying so.
>=20
> [1]:
> https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b948=
1434f9b0b644925a9bb2feaf3940219d
> [2]:
> https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b948=
1434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
> [3]:
> https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b948=
1434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885=
.dts#L1976-L1984
>=20
> Paul Menzel (3):
> =C2=A0 dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
> =C2=A0 watchdog: s3c2410_wdt: Add Exynos7885 support
> =C2=A0 arm64: dts: exynos: exynos7885: Add the watchdog
>=20
> =C2=A0.../devicetree/bindings/watchdog/samsung-wdt.yaml=C2=A0=C2=A0=C2=A0=
 |=C2=A0 4 +++-
> =C2=A0arch/arm64/boot/dts/exynos/exynos7885.dtsi=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 11
> +++++++++++
> =C2=A0drivers/watchdog/s3c2410_wdt.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 12
> ++++++++++++
> =C2=A03 files changed, 26 insertions(+), 1 deletion(-)
>=20
>=20
> base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328

For the whole set:

Exynos7885 has two watchdogs. The other one is present at 0x10050000
like on the Exynos850. The IRQ I haven't tested but I suspect it to be
232. As for the PMU registers, I currently have no information.

This is the reason I haven't submitted WDT patches so far, as the other
WDT is kind of undocumented currently.

If information on this gets discovered, then at least the DT bindings
will probably be wrong, as samsung,cluster-index will be needed.

Best regards,
David
