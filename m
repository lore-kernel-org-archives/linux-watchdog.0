Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582127;
	b=hg2R2hJXuiCRzqJZvP+eON900Q3r5t9fLIGxFuBPCUiwD7+LJWOncXBYt/a/aSP3NyXf
	 HkzsAJAsWv1C/9Tijz7hhnGolmv5DvrwmMB5CM5mgOl6nMqaFY9iG7Xw+OGOcQxq/UHnZ
	 7qCz6wfiQiQP21CbQYWUahXv96Hqfa9P7bww63HKgmWCKj5BoGcDrIGiNtUZygobqs/wR
	 ySyiqaJQDMSNMIzOa5JsFR2j5AT2lINQBBh8k2EL+QnM0HgAkZ2pNW3Mzy3IJWm6xW2RQ
	 WISkl8oNbbyzLk0euWfkQgGdF/pTosArKqV4oK+vtjNAJJGmAXi13DvwCidDkM9FPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582127;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CqTdETu9YaCElDLmXgHvXEtP1h0cGg+4GcNUkqhlPuE=;
	b=dc6/AshkZRrzWugbNTvsuBofg9jwa4+Nh+3vFjXuNh5AkyNhq9xs2RuOR/SFMa9u7HRb
	 YYrJ/AH1CZN9nh1UoMqh+yigHH52Yc5n/aKrMJSe0sShCKoburEIgRp4N5v5DHHuy06AF
	 qoNMg/CZJXUYQjqDlhb1blIkde5sC3Kff15dg90BJyQKKYB3Wi/5DiNLnYXIsxMiK3fJ6
	 IRZV1t2su53ig4isfiFfypXwNmiDLnyiwy/kj/O7ThBriMraICgqC13dwBJFnyqjqVJxI
	 gVxyDkS4liP11Hel8IlYfCgxLxZXDnDfjUGw/aL8uuB74e9eEGUSbni6zKdmoVhn9Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Eszca1cr;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38000606A331;
	Fri, 18 Dec 2026 08:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38000606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Eszca1cr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797582124; x=1797841324;
	bh=CqTdETu9YaCElDLmXgHvXEtP1h0cGg+4GcNUkqhlPuE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Eszca1cr4tbKh6X+7w5cAaZizVVoUhYh0chCMj8vCX7r2gO9VVJjkdJ8t6S5+56J0
	 lA8YHx8jQdc70JuqQMmRGHiym0daF8dX3YUzltYnlYqcc9dKE0R8DEnbl9CbCwv4xZ
	 jFUFdqDollJvAX6h3JPVlB+dCaEjA9plyfoQllTiSUZowF3SEapr7ZdEw/+0Bqw3dV
	 c36CEgtYIxyHX3TynpIAQxKkVJRdN2ohCP1R98FQ0ti8Zv+96IMSpylHY3wfAjcu1m
	 Y7T4X97sMPkaYrRz+omEyFrPqjG0gzTsX2D+tr7vFdre9bW/QNWPrsUUf3ISs6xd7v
	 Do/VN+f9vYhUw==
Date: Fri, 18 Dec 2026 08:21:57 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 6/6] arm64: dts: mediatek: add Motorola Moto Pad 2026 (sycamore)
Message-ID: <CejFbWhpjH3QKWnF2a8xYnxwopFXoE77HV2Re8RigZxpfTd4CRxaNmNrHuZEJwwpmMjZyj6YxkI4t8wTrQBBgDRnKB13ng1kQ9477ICICj0=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: f885858750fe89dd3b2c869690c3c402b1790dc9
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> Add the initial board devicetree for the Motorola Moto Pad 2026
> (XT2575), an MT6835 tablet with 8 GiB of RAM manufactured by Lenovo
> under the codename "sycamore".
>=20
> Describes the board and its memory node. The bootloader updates the
> memory node at boot with the detected DRAM layout.
>=20
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

...

> diff --git a/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts b/ar=
ch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
> new file mode 100644
> index 000000000000..1856789602ef
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
> @@ -0,0 +1,22 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Motorola Moto Pad (2026) (XT2575, Lenovo codename "sycamore").

codename is already included in the filename.

> + *
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "mt6835.dtsi"
> +
> +/ {
> +=09model =3D "Motorola Moto Pad (2026) (XT2575)";
> +=09compatible =3D "lenovo,sycamore", "mediatek,mt6835";
> +=09chassis-type =3D "tablet";
> +
> +=09/* 8 GiB. This node is updated by the bootloader at boot. */

Does this device have only one variant with 8 GiB?

> +=09memory@40000000 {
> +=09=09device_type =3D "memory";
> +=09=09reg =3D <0 0x40000000 2 0>;
> +=09};
> +};

Best regards,
Roman
