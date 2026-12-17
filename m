Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475499;
	b=oxnuR0+cukZPO0UHtp4yugZkgyYFiVZXp4oWRZoROv4GpBsgZ3uGE6494ssyCK+xHP0N
	 W5YVdqoGoQltxI22TM2FpS/wrA9+hqW82GaARMaUSEPO7ja6dW0FAoObBFadyOGeXXwtt
	 nn+/SuhsspC8v9LWVvqgCsMpA8nA7R0WdS6f6kqwdqpyiV3iSSJ1coVaQCkq35cc7QMV5
	 8o1LxhTVZTlLonmZT9oWqeGNH/Lpi92aB3PK5MrsY8pi5WFSBcSa0Af89dt05fySxn9nJ
	 sGkqqpKm35m7aGgZRAtm2EIUQBNOixF3v+qc4G2m4TjCR4q+zFlFd/GIX7HTy4DXhXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
	b=UwbASEBYkeRkjF8FluU6UXJ4MnOSdrV0cvM6ghYhxJAGNMRDHt9uMOQ7Gk7NC+bjKSn0
	 diHcmxj9n1bMBkVD37jo7L70hTpJNX47FhXzvHPi20j5zF6u+aKzw43KIE5eED1T/7TF3
	 0b0NakfCeevQ5QpsoNBAQJgmQFyHDvhy0bHT98oi80YvG9X+0oulcqtbv4P4CguQu4u8V
	 J3Qcs0YzDRAnt98iB/jK7IHdXQeVkf+6FqZlsejlAOrvN6JlQCDTk4oFAW5gwwt+MNfpt
	 9nWUGPH3z482MRcyjEnCGZvJnDiox4WHVZDZQ8+LSv6vIBu7cMXe1sGmYUN58/72O/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH77UFqp;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81337606A31D
	for <linux-watchdog@vger.kernel.org>; Thu, 17 Dec 2026 02:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81337606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH77UFqp
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so1397765e9.3
        for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475498; x=1798080298; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=kH77UFqpHA+qyhG2TcT7XOnm7CfJB67kG5kV+yfl3VYcRsIvyteID87u2JejSLVdY+
         Q3cUSP8XOpXclcuuuzEj7mQy/QkG9AVMaidTXhDZlOEdyzGxBom7epVAPQMWcMS4zg0A
         3UBM5FZXh1kdurfrNF3wQ2O67ReH5EmsA2UT+4D4TA8j4dnuaNqQkTu6zuchX93rccMy
         44ZpP/1MDV6FuLoLj30SGfDjgiDso9EPwJeEms5wmiv+0cGNGYpgDYgiWK9NQiG5G7hi
         dgEODoEdI9W9yZowcZisj260mY/hA+R5v8/0fMYjtltU15ZekmOteKSfo8NGkT39ltz8
         acgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475498; x=1798080298;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=K+kFnOpBEg24FhhitobobdRYHwzkebMo+8gN0c6bGwvFgkTSOFLeaR1EdSoc8hfkSW
         5Zf5hMAUUfILOQgxzWMYvybrhyIUjWSpaD3saRR5/vjQz4fR3uJkKbQK8WNlyrGGgCHQ
         8aWly9TR3Lxc0LNvyn6vqJ6OlKq6NdNISAWJt1+02UARVtfJQ4omQkxgDy/Ij71NUzUQ
         rVvNlNQ8JricUUelr+s7hULZr7DPd5oRN2WhyfV45Z4pAwdIdo8uvK7JMho73lK1LkuQ
         VsZwCQRASPMUN4aCDz2oisZUmvPMvnBYP2DhENq0RffgQPgZmJx1wqbNYy1b3y2l09T8
         FbMg==
X-Forwarded-Encrypted: i=1; AL+hErFkn9DiKh32PxML94x+y2Qnx/uUdrdHCGrxsI/zxQirEIrRMHMSGxmcvt7o1EzmFMyqP9WF7QGFwmJK5Kqr+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUcK8i8QchLq0gXSDn2b3tk2T7l7Pm5Xi2Z7bXaA3cTjgnwEVR
	aWIAPd6zhBsxH2/cy7aoFct63byQMXK5LcKnbW3zFsw19qjTjzXN0882
X-Gm-Gg: AZFdTZf9dmdFWTCVCtl1Oc34Yj+bknOqgs3QB17noVMdY61sjuxNuW8zCY7XbJRcqUH
	NNImYYCGn85j19M3e+vV8tMUulkPDjFmUHHMgL7ChnffUUsH8azI6p2IKBNU63kfOKXv3JnNI1W
	VHyCI+gDTPAKHyz4iHaE+Q6/VAB9XIrdJ8szNAu4z10h1N5Zl+AnspM+iXoWe6cousXaD1cTk52
	f1DDtfHxXyp46Y2NV5BGA+t3OF+vFHp1JLzyefOKc4grKnABhwFzLTfsSh98X2TOxcEnFb2WMiF
	pD5NZrq41g0+b2I8zULykxB9tqbB55JEkA4iciyLXDYMjo/9MadXhRnU7YTNRSjmUMmpGD2Q9VE
	7Wq8FDQ19VG+kz5wfLFpTeTc+whECItzBMje0bTYkAc2QF/KG4IDZCkHS5DjRwV5EtJ8vZVD76I
	tGntkAfffP1y0TawPwbofQbohzqw8KxDTOAAKSDS2rb8FKHgd6ufY0FzcZSTpSGQDzRmGOs6Nnv
	T+9UhDVdzdFxOwmFdwxVgoL+/RueYEFGI5v3J0G48lZLLR03MQ7+qKb5K05r2ZBFN52LjBtjxiU
	u5v7Jxu+9Vq9YmJWKA0O5eHczhcVx0fIHeWAWmuGZ7E7LVii7qRQWLtzQsP7TiPYF8v/G3gNyze
	5p4YwHyBIVniVpAZg/17mX+UN79jtMAeGkwDgknFz4nFNDhIrptHwAkiEe6p1ve0ouiUJYt0=
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bd9e139c9amr6810865e9.33.1797475497836;
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm46556505e9.0.2026.12.16.18.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Message-ID: <3ba843337e865b11718f41720c48bf9010569c44.camel@gmail.com>
Subject: Re: [PATCH v2 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Wim Van Sebroeck	
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Krzysztof
 Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Umer
 Uddin <umer.uddin@mentallysanemainliners.org>,
 linux-watchdog@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 03:44:56 +0100
In-Reply-To: <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
	 <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 22:11 +0100, Paul Menzel wrote:
> The Exynos7885 has two watchdogs, WDT_CLUSTER0 at 0x10050000 and
> WDT_CLUSTER1 at 0x10060000. Both are controlled through the same PMU
> registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET 0x40c,
> RST_STAT 0x404), with bit 23 for cluster 0 and bit 24 for cluster 1.
> Select the variant with samsung,cluster-index, as on Exynos850.
>=20
> Samsung=E2=80=99s vendor kernel for the Galaxy Tab A 10.1 (2019) uses onl=
y
> the
> cluster 1 watchdog, through its "samsung,exynos8-wdt" variant (mask
> and
> reset status bit 24), and that kernel=E2=80=99s log on the SM-T510 shows =
it:
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 ffffffff,
> MASK_WDT_RESET reg val: ffffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 feffffff,
> MASK_WDT_RESET reg val: feffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set fals=
e done,
> mask =3D 0
>=20
> The cluster 0 watchdog runs from reset (WTCON 0x8021) with its reset
> masked by bit 23; clearing that bit and letting it expire resets the
> SoC with RST_STAT 0x00800000.
>=20
> Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
> both watchdogs enabled and `s3c2410_wdt.tmr_atboot=3D1
> s3c2410_wdt.tmr_margin=3D60`: both probe,
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10050000.watchdog: watchdog active, reset =
enabled,
> irq disabled
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: watchdog active, reset =
enabled,
> irq disabled
>=20
> and DISABLE_WDT and MASK_WDT_RESET then read 0xfe7fffff. Closing one
> of them without the magic character, while the other is still petted,
> resets the SoC 60 s later; in the next boot, RST_STAT reads
> 0x00800000
> for cluster 0 and 0x01000000 for cluster 1, against 0x20000000 after
> a
> software reset.
>=20
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Tested-by: David Virag <virag.david003@gmail.com>

Tested on jackpotlte (Samsung Galaxy A8 (2018)/SM-A530F) with both
watchdogs enabled in DTS, both with soft_noboot=3D0 and soft_noboot=3D1.

Best regards,
David
