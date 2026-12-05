Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494947;
	b=3Ddy5D5Gx+qycmdncr4lk98vYQ6VJ+t1w44ZtwXcG1lr3qZO7+jFgHBOnT8rI5u0qmlT
	 eNEDuEgFPT+wBXuD0lbn2hIKwwHYqfcrrwgdM1P+Yhr8aWeGIvPq+cGUSohZtNSqkwZ7N
	 kLSBCgWxJScCm+Ncp7FGpXL6UzEeXcalE5yHwX1g+6vHMkPSm33ZxuscRz84ClxbSw3s+
	 SMvd+QxNKGvHP3Ri1zO++ZHxyPODnTTtH2h8/udA17yQo53pmQVgcM9/7ZNs0MiTNiDoS
	 uctuwU1SgW/gvuxHenVZibKYh9dxZbY4eZk+nOfCc5aI0YvPSPV1qjpfk7e4i6dvE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=h9y6l48fKtPsHFTyejizBARoECFW0lkgLj+N6QWy49Y=;
	b=UvQ9sPN7EGF1QFjsFf5OGScBEjFLjS2HSRV2C7v3FyTPIyfgyXiUVULAHwrsa9f3F1qc
	 PBtftb87aX6jQNBSHQGUY4+GffEX+cCV7TfVkaB/cx8zvuydcmL5gKYR+nlnYoFHhqRGR
	 G5qk5tkEQ/wCpR2Tp4WeTMx4edOkb8tue0za5ha+Bh5WkZSNCrMGwek0DoxsoPyBm3V/U
	 nkEpcXRePB7eB//OrLNucmnoSn/SlaRJJ8MA/R3qR+y5/f/8ZhFycbMK7BTzI6utVS+jY
	 M0EtY16fHbcXeaq2Xjri1BUIDGdNy1zyTVxXZ7joC+vL2lrW+bAs0byg2f9hHeJq68Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSoipZuL;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9AD606A32F
	for <linux-watchdog@vger.kernel.org>; Sat,  5 Dec 2026 18:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSoipZuL
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1538499f8f.1
        for <linux-watchdog@vger.kernel.org>; Sat, 05 Dec 2026 10:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796494946; x=1797099746; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h9y6l48fKtPsHFTyejizBARoECFW0lkgLj+N6QWy49Y=;
        b=sSoipZuLPcg+1T6fstzCG7Q91OvU8UK6CCd6O3Q2l1W0mK1n1NvQ1Od1r+NmF5XlIj
         KGB20KeqGF+V7oJWtyafN9+uxy+7DA8hHz7wIH3lm6bJ7ZOrS8SK+rfn/w1PuudhKIpS
         UY+UvLmWJxkHbXLqK5Xx4yzUObjh4g/OEPHwTmxHesPSH7TMNfX6QZjhHEDo4juiS8LV
         StlMDcwC8eZ2Q/ax2qkw3/gFb/T+P91hJxeP/uhJDoYC6E1k692ItrRY/+WQFcTIpKsL
         dpTBUvzDbgF4VxGoBdddLxWziIHLM0hwEV1XS6ChC68EJF0zwSU/JgNG4xky9rYyVnWm
         XfXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796494946; x=1797099746;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9y6l48fKtPsHFTyejizBARoECFW0lkgLj+N6QWy49Y=;
        b=ZKlPAoLdqxSHLCmkrVAbdF3+W3xZQGFlQeYgGlJrZudzf4ftA93DD65d01nSNVjPP7
         +f3ak+X+jV3o5jeINzuwxxwEFMd9Mk0sEFCxczQXOhjFRm0sJiMrSlM4rpLYcik6WDRT
         HCbOqa8kvoQDQywlIz214KShDunG8llvUrOBFbj8FLw+ZpGV2sT5SACN6jKEi0y0nR39
         3ncAADUSakXlzk7gZEPQBc6xQ29Bj9m0IQY6uU8DvkM1qiA6Hat8eTGIs4DckfbcWBgL
         fjnlj+bupvID6tjX3c8AkALpGkApyJk3ubKVqawyZbWTlzvAcY5dDQUVfNyQ48qP2Yq3
         ieKg==
X-Forwarded-Encrypted: i=1; AL+hErE4I95J0Gb+FoAoE7Ot+MLRMXThwNitbg4Vmibx/21CY6CQhpmA1JGMS/ECfS0EaLGH0UwQNHe38lwYXIcOAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0VH2c9K6nsixdhvg7SMkf+KHUIN/joYr8h1y53xJ+DOWx1Eco
	S32QKUxXx9F7tU9sp9CCsLHdYiU1nbgOmC2GoOv0p1MTyQ6ZtKCUNr7V
X-Gm-Gg: AZFdTZfVwk3bcFv0LqkgLRq1fiP2d5mQ7oSC5oVywskHu3KbDYuugpXb/1MLVO/e1im
	eN1RxU3rFFsWoXbhtkJ1Vtrualq5NtEzOJZk6LLtchYzsqdMmCBWVcGs2+GBwIylNgVTtNLE4iC
	z7rCELWx4137QIi8U05TIPFS6jMAuU5ukRoUhApq88ToWIyXEahAQRocAEwS7pfLF4x/1CiV5Tx
	rkDe0dVZa6NosMk0CMzh2wEZD5XRuYN9qVCgHA+o1pVjEWEwcn2AYfUYWS/QFtJxsEdR2ofk0Gs
	rUiyJkS+PEXnQPt0iguyiU/LZhP95wVS5fr65nvrowuH682r3s9Yjohf8fzZ+7foEfAK2sbixlt
	llc1P6C2hD35mpubY8ts6NzDD2AuT/vojGg3sXMelhyd02zBhaNI5SUHHK+funf/+MuD/biygcp
	0Byqdo3Dbw9580xjXBHd/xjDrG9DYiPTMAuzxOBDU3Y6Ggp3niUGD9vI/AmGUfxBVV4fhScSqhy
	MeBfc2VmajyAoJoCbsbW8Q0jNFKixu+iWz/bdaDUkC8H6Yv4df9Te16zbvdn2rjhdEtMlTqm223
	upSVFNeTV99paCIn21HuXEhVpzZdUGKv0eb64iHqOzb1mq3CoQDK3GpvtWXwHA5AYjKAYM48A5Z
	tDfy8QRGLFhHixgOweahZFD5qnHd6
X-Received: by 2002:a05:6000:2413:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4d1e8cc3678mr12311633f8f.19.1796494945617;
        Sat, 05 Dec 2026 10:22:25 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm12082405f8f.34.2026.12.05.10.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:22:25 -0800 (PST)
Message-ID: <bdc6ed3c39f191be3c9a53dac54d3cc258cfcb0f.camel@gmail.com>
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
Date: Sat, 05 Dec 2026 19:22:24 +0100
In-Reply-To: <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
	 <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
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

On Sat, 2026-12-05 at 17:44 +0100, David Virag wrote:
> On Fri, 2026-12-04 at 18:48 +0100, Paul Menzel wrote:
> > The Exynos7885 has the usual Samsung watchdog at 0x10060000,
> > controlled
> > through the PMU like on Exynos7, but with bit 24 in DISABLE_WDT,
> > MASK_WDT_RESET and RST_STAT. Add the compatible, the driver variant
> > and
> > the SoC node (disabled).
> >=20
> > The values come from Samsung=E2=80=99s kernel source for the SM-T510 (L=
inux
> > 4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c, which
> > the
> > SoC uses, with mask and reset status bit 24 [2], and the watchdog
> > node
> > of the SoC device tree [3].
> >=20
> > Patches 1 and 2 are for the watchdog tree, patch 3 for the Samsung
> > SoC
> > tree.
> >=20
> > Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
> > a
> > board device tree that enables the node (not upstream yet =E2=80=93 it =
is
> > meant
> > to share a dtsi with the SM-T515, exynos7885-gta3xllte): the timer
> > runs
> > and is petted through /dev/watchdog, an unexpected close resets the
> > SoC
> > after the 60 s margin, and RST_STAT bit 24 shows the watchdog reset
> > in
> > the next boot. dt_binding_check, and dtbs_check of the Exynos7885
> > boards with the node enabled, report nothing.
> >=20
> > I found no other work on this watchdog on the lists.
> >=20
> > Claude Code (claude-opus-5-5) helped with this series: it looked up
> > the
> > values in Samsung=E2=80=99s kernel source and device tree for the SM-T5=
10,
> > wrote the changes and commit messages, ran the checks, and ran the
> > tests
> > on the tablet. Each patch carries a note saying so.
> >=20
> > [1]:
> > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9=
481434f9b0b644925a9bb2feaf3940219d
> > [2]:
> > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9=
481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
> > [3]:
> > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9=
481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos78=
85.dts#L1976-L1984
> >=20
> > Paul Menzel (3):
> > =C2=A0 dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
> > =C2=A0 watchdog: s3c2410_wdt: Add Exynos7885 support
> > =C2=A0 arm64: dts: exynos: exynos7885: Add the watchdog
> >=20
> > =C2=A0.../devicetree/bindings/watchdog/samsung-wdt.yaml=C2=A0=C2=A0=C2=
=A0 |=C2=A0 4 +++-
> > =C2=A0arch/arm64/boot/dts/exynos/exynos7885.dtsi=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 11
> > +++++++++++
> > =C2=A0drivers/watchdog/s3c2410_wdt.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 12
> > ++++++++++++
> > =C2=A03 files changed, 26 insertions(+), 1 deletion(-)
> >=20
> >=20
> > base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
>=20
> For the whole set:
>=20
> Exynos7885 has two watchdogs. The other one is present at 0x10050000
> like on the Exynos850. The IRQ I haven't tested but I suspect it to
> be
> 232. As for the PMU registers, I currently have no information.
>=20
> This is the reason I haven't submitted WDT patches so far, as the
> other
> WDT is kind of undocumented currently.
>=20
> If information on this gets discovered, then at least the DT bindings
> will probably be wrong, as samsung,cluster-index will be needed.

Update: From manual testing on jackpotlte, I can confirm that the IRQ
is 232, and the PMU registers are the same, but use bit 23 for the
other WDT (both rst_stat_bt and mask_bit). The other WDT is perfectly
functional.

Best regards,
David
