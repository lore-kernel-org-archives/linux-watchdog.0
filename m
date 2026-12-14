Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245535;
	b=z3gwFW7svehFEh4/wQwawRpY92VItyoID8GiJ0L1XRBbiM3OFfXXKvuke0h5z+HropLP
	 zypOcWdVZDm1nGzhvWDfDmUoWGWzkjM2w4PHwxwKPYrxU05zPidio8h/8v6Oeetgs3UAz
	 C8UW06iYJqgEoNkNMAj0RT55O2fFi+Fogqnm5NPbsfuUy0OkwaMmKhOSaZH8ThR6v3i/2
	 xGL7jznmPpu9oI6nWEwbVAxFlC2pmJ5q/Cgz7FThNiiUx6jfQU6hZfuNK2d21b3jhGW2a
	 OxYuxPTEVoxK1Z2z5/xB+DKaN8twNDaRR6+56HiLvVlf03NFztMdSOJCwuHtXldINfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PWsKqR+6jLgj5L9D/DOu0dNUPTrwtgA9tcH+s7BRsw0=;
	b=LBYKys27zRudIWQMDNvPM4alB7NVUD39++/AIs4Lyw2dGkgFjBljYd8jgjsUGo3+M1OH
	 adkbK4HdP2xnJU4Qy5Q3CkQYpqLDLbkJ9G1WS03v1FTk1DDwJm1UnPj5vwb3xOqVaRFuC
	 LTp7ZJD74LAh7EgOwAE5SOgrKjrmenINTHRmTCNJB7oDloSblT93QZR8EG9jZATs+334S
	 vcZuhNgSUqwRs2QS5yfzVrE8bkZUl7oFjHaPHh700nCS56VKAvqCrDXO/2cmWX2zsUCv6
	 5pWGiohDWHMK93zj+3WBJa90GffoZ9fjAiiiaRpuHuCNJ0weiPMwpgU4wmaq1C4/VLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KlIC6/NL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6043606A31D;
	Mon, 14 Dec 2026 10:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlIC6/NL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185731F00936;
	Mon, 14 Dec 2026 10:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245535;
	bh=PWsKqR+6jLgj5L9D/DOu0dNUPTrwtgA9tcH+s7BRsw0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KlIC6/NLqIjPS1nlT6KIPMsZoHS9JfdI8ikq5PNEooXRghrrBunnDD4BxUQzpVeXq
	 gP+SXi9xWLTl0OqXuAYWNBcym5Fp65ESxZrly69S7HDasgtLjNsJ+0euZomYo//Mbl
	 TCV67sja2ajc4HNpb5Y5r+RJWiTFj8WWeB40C7piviJi23J85jS3gG0F6OMs25s689
	 JMAff51509UwQwQPYn1Hsj5s/J1ItfhbZYzumxH/85g+GIBML9F+xqCzzPplwqDoWR
	 1YJ6CQjbz8tXxDnPeynlmek6VzZd3f4WFjMWp5ZZURBGc/Jy7c5SEAnO9jbvA8CwuQ
	 Zw7XDlNTyA23w==
Message-ID: <sashiko-outbox-268340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214104116.8216-2-shivprakash.gupta@nxp.com>
References: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
 <20261214104116.8216-2-shivprakash.gupta@nxp.com>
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
Date: Mon, 14 Dec 2026 10:52:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] dt-bindings: rtc: pcf8525: redefine timeout-sec instead of
  watchdog.yaml ref
- [Low] dt-bindings: rtc: pcf8525: missing interrupts to interrupt-names
  dependency
- [Low] dt-bindings: rtc: pcf8525: interrupt-names accepts duplicate
  intb entries
- [Low] dt-bindings: rtc: pcf8525: vendor nxp,xtal-type listed before
  timeout-sec
--

commit 88482aa6699aab76f48e5c41c83e4d3ef50fffa8
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

dt-bindings: rtc: Add NXP PCF8525 RTC

This commit adds a Devicetree binding schema for the NXP PCF8525 I2C
RTC, describing its optional INTA and INTB interrupts, crystal model
selection, and initial watchdog timeout.

> diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml b/Doc=
umentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> new file mode 100644
> index 0000000000000..bb8b6862cb9a6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> @@ -0,0 +1,80 @@

[ ... ]

> +  interrupts:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      One interrupt may be INTA or INTB as identified by interrupt-names.
> +      When both outputs are connected, INTA is followed by INTB.

[Severity: Low]
Should the schema require interrupt-names when interrupts or
interrupts-extended is present?

The description relies on interrupt-names to distinguish INTA from INTB
for a single interrupt, with no unnamed default documented.  Without a
dependentRequired rule, a single-interrupt node omitting interrupt-names
passes validation while leaving the pin assignment ambiguous.

Adding dependentRequired for interrupts and interrupts-extended, or
documenting the unnamed default order, would resolve this.

> +
> +  interrupt-names:
> +    minItems: 1
> +    items:
> +      - enum: [inta, intb]
> +      - const: intb

[Severity: Low]
Does interrupt-names accept the invalid pair ["intb", "intb"]?

dtschema does not enforce uniqueness on *-names properties by default,
so two intb entries match both items and pass validation despite the
binding requiring INTA followed by INTB.

Using oneOf with a single-item branch (enum: [inta, intb]) and a
two-item branch (const: inta, const: intb) would reject duplicate intb.

> +
> +  nxp,xtal-type:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description:
> +      Crystal model used by the temperature compensation engine.
> +      Value 1 selects -0.035 ppm/degC^2 and value 2 selects
> +      -0.04 ppm/degC^2.
> +    enum: [1, 2]
> +    default: 1
> +
> +  timeout-sec:
> +    description:
> +      Initial watchdog timeout in seconds, rounded up to a multiple of 4.
> +    minimum: 4
> +    maximum: 1016
> +    default: 60

[Severity: Low]
Should timeout-sec be listed before nxp,xtal-type?

Per Documentation/devicetree/bindings/dts-coding-style.rst, standard
properties without a vendor prefix belong ahead of vendor-specific
properties.

> +
> +required:
> +  - compatible
> +  - reg
> +
> +allOf:
> +  - $ref: rtc.yaml#

[Severity: Low]
Should this reference /schemas/watchdog/watchdog.yaml# under allOf
instead of redefining timeout-sec locally?

watchdog.yaml already defines the common timeout-sec property.  The
established pattern for multi-function devices with watchdogs is to
extend watchdog.yaml's $nodename pattern to allow rtc and keep only the
PCF8525-specific minimum, maximum, and default constraints here.

Also, "rounded up to a multiple of 4" in the timeout-sec description
describes driver rounding policy rather than hardware; documenting the
4-second hardware step resolution would keep OS policy out of the DT
binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104116.8216=
-1-shivprakash.gupta@nxp.com?part=3D1
