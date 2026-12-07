Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621288;
	b=Pejl/vLi7NmyVCG4oyal7KlnLfV1HiOHghzy+4Kuy2S57iYWdoGfGSXEzjSrE/lfn+k9
	 VQDUNP/45nKgR7o+uSmKzo6LPEjZqE3IUso9PouqT9fWnPYnFJaqLz2OzaWaXDh/GvJNS
	 2uIH7OB9Do2j0xy0f5S9g0bYRH5cexBA0TswjB7FiRVUvRSkrwzYJNToWqfiAotQTgqyi
	 bvNYGRd3bcMFWd5ABgYkw5nJxpDCGfyfphnESUrP1g4WI96IHr+LIy/szn4WDOC8Z7Krs
	 deVFAK2FSHxEYj5d+SiHy88LO8OibJ1kIlxGnrsGgpIrH/MVYm62HRTu4Lg3rpAD3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HIac6vWB1mhvWo5opLIqSgfsVuHOiBjvchmU9fM/Nss=;
	b=y7Fsiew2fpgyU8fqjexbP9GPXIP2Q2VR+xYr7aq03Yi+64bEKhGu562JOJhF4XepQSwb
	 DyI7wahjqe8v4np1cVG7Vqn3Y8VAGvuSQoUTuM+etp5dmMNzh5vBHyrFNGTg74xqKM4u2
	 wZO3kwPI0fqdbmAcTWrtFPQzcZmrrzIQNrEbb69mg4AQqD0LyDA+indg8LBqSWqmf5mXy
	 NSCGsuDtrcytuIQmPR4mBhuQ5svFLpi09bOwG/VnVVpuS+5e9StwMGBRlwTtj9A5eZrls
	 0LDeaiUdcdQla/lWIL48yolTpMXwFrPT0AjIk3hRooAvaI4ASPGY3jHaA28oq8CpiIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aARF7Dk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68478606A31F;
	Mon,  7 Dec 2026 05:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aARF7Dk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1BB1F0093B;
	Mon,  7 Dec 2026 05:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621288;
	bh=HIac6vWB1mhvWo5opLIqSgfsVuHOiBjvchmU9fM/Nss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aARF7Dk+JGpamnK40hpZ6cjxr0WSkXSHXrNVSED9WDH01q4amzHeE8wwD/kZR0Da6
	 bRwonXefa0F21vKQRjvL0dwNxxYnfh9za2NnLzWijluDggAA/xQdxCexqMyFsDL8mA
	 wkrEYfwe5KBsAjIK0GxKbwLUI5vJrDGb9vSorrkjBOYf9WTdkQ4gzEUZjeNeLn98I6
	 pDfvdo/IO0GApWkcal5Fz+O8p2JRoJS/vHKVGdrYcaJBe9NY5UTuEVweMDw44B28wA
	 yTt83tJW8Mm4Yn+ml1+RkAh1CMe7JIXT8yQiktxAQ+nlOAeMNcjT9dhX8y4yTuYIO8
	 nfrvD2gu78SyQ==
Message-ID: <sashiko-outbox-253357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207051209.1600357-2-shivprakash.gupta@nxp.com>
References: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
 <20261207051209.1600357-2-shivprakash.gupta@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:28:07 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: rtc: nxp,pcf8525 allOf rejects wakeup-source
  with intb-only IRQ
--

commit 00c3e54d6960e1d59b7e6a460c0b775a2cb5cbff
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

dt-bindings: rtc: Add NXP PCF8525 RTC

This commit adds a Devicetree binding schema for the NXP PCF8525 I2C
RTC, describing its optional INTA and INTB interrupts and the
nxp,xtal-type property.

> diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml b/Doc=
umentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> new file mode 100644
> index 0000000000000..3c254d3ed74e7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml

[ ... ]

> +allOf:
> +  - $ref: rtc.yaml#
> +  - if:
> +      required:
> +        - wakeup-source
> +        - interrupt-names
> +    then:
> +      properties:
> +        interrupt-names:
> +          contains:
> +            const: inta

[Severity: Medium]
Does this allOf rule reject a valid wiring where INTA goes to an
external PMIC wake pin and INTB goes to an SoC IRQ?

The schema allows wakeup-source with no interrupts at all.  Because INTA
and INTB are independent pins, a board can wire INTA to a PMIC wake pin
while routing the INTB watchdog output to an SoC GPIO with
interrupt-names =3D "intb", which this rule rejects in dtbs_check.

Treating interrupts index 0 as the wake IRQ is a Linux
i2c_device_probe() behavior, not a hardware limit, so encoding it in the
binding conflicts with writing-bindings.rst.  Dropping this rule and
clearing any spurious wake IRQ in the driver keeps the DT ABI accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207051209.1600=
357-1-shivprakash.gupta@nxp.com?part=3D1
