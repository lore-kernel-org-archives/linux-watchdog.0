Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495193;
	b=y0avtBLZCkj/swfuQez+h54Lz476H1ufKJYfqi+DM2Jnkpn3GGxhcKN3Xrmf6UfQEVSQ
	 Sqp1kcWKiKTKVtwOySBbdtqQqgFqdqJnf2I4YHU+iTzb6lLH7Oq0Rzhzcz+dhl2TDVk31
	 ybxHMhp4Fk7C/nu/V8+9f5+GYXrEf4lUFLXNAuVIgfgpd6XbHRp0GbUOCy8B9kwGbGT/z
	 6LRCwnBKoY3aptxpRzl4vVV4TB3WTfs4/tMwPGs9FJObKQ9GbM452+wScwlwhtX6k73ue
	 8DHByKCiGnL0tNURIP09dKB1yVOWnt438YvCwWuaU38WF+Dy1zvBRLxJuuPFu1peMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=1kToNPrmVzq6t2jm2Ly2SuBBx1h3KTs8rXlYZf4iaPQ=;
	b=0Xp8KXZJnKt/7/Vbw/1TshhO+VjFoqpcBfi461jdzmL3AeGd+RvhVD6rsONCN4kKr+8y
	 x3v7oWb4wYe2UxoWjtA2VFkbxQDum5MDQ6i9oV06iyEJvBHXr+iZSzP18ByoKrgTPcftz
	 NRctURJVQ5/pwRw+8fskvOQU5GI0lSaAVDk59nqGZUnVwt4jIq+sK+i0Pc6gUtzgV+Ny+
	 g3KJmZlduTpp8CcYjV55tpKxPup4KZQyMBPHvN0pRMSex+dODeOYp1FNtnzQKufUfFArT
	 Vof+q+fMfYSJ4/OnjkSVF1HFvhyQiqXEoJhck3/AKUE86IAGixptXN7iqzXtIZ5JmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QA/+PeNX";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79D7606A322
	for <linux-watchdog@vger.kernel.org>; Sat,  5 Dec 2026 18:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79D7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QA/+PeNX
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1692259f8f.3
        for <linux-watchdog@vger.kernel.org>; Sat, 05 Dec 2026 10:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495191; x=1797099991; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1kToNPrmVzq6t2jm2Ly2SuBBx1h3KTs8rXlYZf4iaPQ=;
        b=QA/+PeNX9ECG0ZNVhgEs8UneQ97iYQ+UTLLI3ODv/xe8a24xXMfuvG/uvhiDG1QRjK
         DM5k9tDVvCyrsk6nhAopDbJ1BeA3+WW7RBjUxEvUmNWSe7CYhM+cypCXt6MBff7LIDgU
         1+gCaS7SuydBXoyn5EF9XxGEjqCoKOmZKBQ0PcfC78vzvymiOUCQr0ecbTjmdb8ajk94
         XmkZ2hF9b24mXwZg/5x4sgE7yy42adgZ5BLAJX/9hxX9frKuLRJg/C/HWFL+mlM+wCGV
         n6+sBDldWcmyYi4W6grCqLbv98s0ziLzNAABXMCbx68ieo1M7OZwD2R4w5zPus9q4TuF
         iAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495191; x=1797099991;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kToNPrmVzq6t2jm2Ly2SuBBx1h3KTs8rXlYZf4iaPQ=;
        b=sSKZlbgNyW30KFUnZDAk7q6yJc2lz+kfmb9HrHKEk0CvqSrDP8A4tuQIAv0MKOBD76
         IYNvtD28qZGFscoZEa3cXM1AJnJ99HpEfgftDbZSwcJZd9UCwWz97TjEo7JlRn/Tqdsg
         3z9vUXn7b10WrcZ1XIIC8P7mdeOYgm8bc2w2jzpqg5jD5WKBzHkvX802AAG+nLIOdvYb
         jG72inl9+vDxTQqaqviRIj1MQgojae5N2ltdBHy1R+UpDJ6DIhr+a5j8xa7zpnaFC91T
         yh5UK3kUQ7LZTrkQnxcARa1gEwC6z/ujOncg2MAvdmUNelNXVVUj0OHhh/F1aqWI1v0v
         32tg==
X-Forwarded-Encrypted: i=1; AL+hErH+vkch7oUF7eL3v6X9IU5XyZXFaGu3BQBVPprc/Rw0OWP8wAEgjfg+MnoxhyPe3Y5QN4r2UjKiDUk5vcRorA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNRc1B4KDtQ2qAX8/w5GfcqQoXZQ/UY/N4bQoGzTD59rfr8EAh
	oFZWh5HQLXromfYzJUVeGMQnRQHSZr7Hyw0xidRpW9E11AhKbqBiHghV
X-Gm-Gg: AZFdTZex6fJ2owhl2T8Wkq6oU3nZgizayz/EyNRy9hP31l7q1Q4oLQds6kTPnJOe19t
	j2LxwHtGk+ZsSkQY69SIWh84fxhnd0ux2uZCx2BAWsN9DxK1XaR3MP53hxx/6RAy6QQzJzy5ktB
	uIhtJVCSI3tiFoqj5ps02RChqjmtF4VVtjjHPF5UBEbNxnYHuPH274xKF2eUOLR6yFpFeJ5+Ua2
	3KpcHVJtamAzGP/ONrqBvJANU0p0XY4atGob+Zqsa479ApUGamTusIwEvLu/a3+WEmbCCdrRvus
	s611+LnQPQrwl0c4FHpZY8W3tKeqHMoD1gluB7qNcPmJX+EfMYBfrwUL1NvDbi7cUgcBr7uzD+t
	WiOcvqfLZIMKtFESP1WsptR6IQbW7dNRqLSD/WmdzvDAK8Ljva3r47bBYiruye9kRPEplZu7MGJ
	C9dcrjzDbb1oXlvVFIwS7cR9p/hD4A+4i1YPsXLrjbx+RPe+c+BYngcLCrpQr/ncamfjEOVl9qp
	v9bsmz9c29SabmZhDfTll+G7BkPIMtH+fGB8KgFX6Yn/LBfcnPQmWi6eNhdH+9M5Yw58T/imwGS
	jZlXEZnM0yjR9hV5HDGVsQmRSa8UkGqcRvuFwq2VGs9gNRqHMPqagVyRAtVIJ5qweT9n1azNf+Z
	FcqgHM4brI/49xGfY4JsUQiGzeMeZSUhUlZm4mgr1m15N3a2Kig==
X-Received: by 2002:a05:6000:609:b0:4a5:33ad:8724 with SMTP id ffacd0b85a97d-4d1dd3af2eamr12263782f8f.0.1796495191049;
        Sat, 05 Dec 2026 10:26:31 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm11124038f8f.17.2026.12.05.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:26:30 -0800 (PST)
Message-ID: <7f802c3616cbb958f3f0442df9b9eb5f375a49e5.camel@gmail.com>
Subject: Re: [PATCH 0/3] Add the Exynos7885 watchdog
From: David Virag <virag.david003@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>, Paul Menzel <pmenzel@molgen.mpg.de>,
  Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar	 <alim.akhtar@samsung.com>, Umer
 Uddin <umer.uddin@mentallysanemainliners.org>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Date: Sat, 05 Dec 2026 19:26:29 +0100
In-Reply-To: <9255c16e-0f61-49d6-97c2-a2cc5a3bb59d@roeck-us.net>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
	 <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
	 <9255c16e-0f61-49d6-97c2-a2cc5a3bb59d@roeck-us.net>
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

On Sat, 2026-12-05 at 10:08 -0800, Guenter Roeck wrote:
> Hi,
>=20
> On 12/5/26 08:44, David Virag wrote:
> > On Fri, 2026-12-04 at 18:48 +0100, Paul Menzel wrote:
> > > The Exynos7885 has the usual Samsung watchdog at 0x10060000,
> > > controlled
> > > through the PMU like on Exynos7, but with bit 24 in DISABLE_WDT,
> > > MASK_WDT_RESET and RST_STAT. Add the compatible, the driver
> > > variant
> > > and
> > > the SoC node (disabled).
> > >=20
> > > The values come from Samsung=E2=80=99s kernel source for the SM-T510
> > > (Linux
> > > 4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c, which
> > > the
> > > SoC uses, with mask and reset status bit 24 [2], and the watchdog
> > > node
> > > of the SoC device tree [3].
> > >=20
> > > Patches 1 and 2 are for the watchdog tree, patch 3 for the
> > > Samsung
> > > SoC
> > > tree.
> > >=20
> > > Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510)
> > > with a
> > > board device tree that enables the node (not upstream yet =E2=80=93 i=
t is
> > > meant
> > > to share a dtsi with the SM-T515, exynos7885-gta3xllte): the
> > > timer
> > > runs
> > > and is petted through /dev/watchdog, an unexpected close resets
> > > the
> > > SoC
> > > after the 60 s margin, and RST_STAT bit 24 shows the watchdog
> > > reset
> > > in
> > > the next boot. dt_binding_check, and dtbs_check of the Exynos7885
> > > boards with the node enabled, report nothing.
> > >=20
> > > I found no other work on this watchdog on the lists.
> > >=20
> > > Claude Code (claude-opus-5-5) helped with this series: it looked
> > > up
> > > the
> > > values in Samsung=E2=80=99s kernel source and device tree for the SM-
> > > T510,
> > > wrote the changes and commit messages, ran the checks, and ran
> > > the
> > > tests
> > > on the tablet. Each patch carries a note saying so.
> > >=20
> > > [1]:
> > > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4=
b9481434f9b0b644925a9bb2feaf3940219d
> > > [2]:
> > > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4=
b9481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L2=
00
> > > [3]:
> > > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4=
b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos=
7885.dts#L1976-L1984
> > >=20
> > > Paul Menzel (3):
> > > =C2=A0=C2=A0 dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compa=
tible
> > > =C2=A0=C2=A0 watchdog: s3c2410_wdt: Add Exynos7885 support
> > > =C2=A0=C2=A0 arm64: dts: exynos: exynos7885: Add the watchdog
> > >=20
> > > =C2=A0=C2=A0.../devicetree/bindings/watchdog/samsung-wdt.yaml=C2=A0=
=C2=A0=C2=A0 |=C2=A0 4 +++-
> > > =C2=A0=C2=A0arch/arm64/boot/dts/exynos/exynos7885.dtsi=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 11
> > > +++++++++++
> > > =C2=A0=C2=A0drivers/watchdog/s3c2410_wdt.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 12
> > > ++++++++++++
> > > =C2=A0=C2=A03 files changed, 26 insertions(+), 1 deletion(-)
> > >=20
> > >=20
> > > base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
> >=20
> > For the whole set:
> >=20
> > Exynos7885 has two watchdogs. The other one is present at
> > 0x10050000
> > like on the Exynos850. The IRQ I haven't tested but I suspect it to
> > be
> > 232. As for the PMU registers, I currently have no information.
> >=20
> > This is the reason I haven't submitted WDT patches so far, as the
> > other
> > WDT is kind of undocumented currently.
> >=20
> > If information on this gets discovered, then at least the DT
> > bindings
> > will probably be wrong, as samsung,cluster-index will be needed.
> >=20
> Sorry, I don't immediately see the point you are trying to make.
> Does the existence of another watchdog in the hardware in any way
> prevent, impact, or even influence adding support for _this_ watchdog
> ?

Kind of.. The DT bindings for multi-watchdog Exynos SoCs have a
samsung,cluster-index property, that is there so that the driver can
differentiate between the two (since it has to due to the PMU
registers).

This set (as I understand) instead describes the DT bindings to not
have this value, which is a mistake, since it has an other WDT, and I
have now tested it to be 100% functional. Without that property, it
will be more of a mess to add support for the other WDT, since
requiring it later on would break the old DTS.

Of course, the driver can be made backwards compatible and so on, but
why go through all that trouble when we can just do everything properly
from the beginning?

>=20
> Thanks,
> Guenter

Best regards,
David
