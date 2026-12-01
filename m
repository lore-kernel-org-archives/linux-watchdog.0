Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101943;
	b=R/8FGwucTwnzPO+IqJ1Vh6PPU1k8OO4IFF8inHXV9rai8XfOkKdHFgZxTioSd8BmMQRi
	 sStMqKnLeotQUUAA31n82h66jeE9ABSy0ObAN/Md4B6S4/Zqfq7Tu1H0uMh4My92TNO7M
	 XJc6wMSLbMkR/Rkg0dVxYktY4T80ZmnYemEgFRk+4Q6EPjO8U5MTVtA/Xk39pkGK72/cq
	 uAFT7vY9IJeKpbWcKjFZdtD9MKq9blIBMVR8be7SUVpaHPuBaSaBw9pgv8byyFtjtITEv
	 K5gR41yK6YkA4U0VdJdZ4t8uo2EEa8X8qDtsA3rGGrPmBMJUgQ8eqAkt3im++nRyurA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wsQb9MH1qh6nSsYY3cgZDt0lhzjkgO1kR0xvL6VYdq4=;
	b=mtnGXgiK4bY5NRzleFz+H2esy95OwMYgbcx2u5ucc0iCamBAXBzFN/HZkSrX0pSe3Y7N
	 MKY42nIW8n1qhv2LCXXi3W49M6ND6f0POew/RN6KT44bKZ1luX0rnH13pwjdscUSw2jDf
	 Oq8T4ZAeVgE9d97Q+XFg4edMXprqvn4KeO+cLM+sHx+L/Ex5kkH6vccw4sC11iYdiosco
	 lYECyOLx1StyerqZtECbTlTgWA8BDy4nfHlLS/Gd2uRcjGq34k9RjumAYqvV7zx4ILzs+
	 RXzzv2ivlpQL5ySMsgNhtuJqvyPX3Hi0LyFJVA8OTr5DYB1qQv6M2nQ8EL93MbpCpWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXtKE1pL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C1D606A31A;
	Tue,  1 Dec 2026 05:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXtKE1pL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E191F000C1;
	Tue,  1 Dec 2026 05:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101943;
	bh=wsQb9MH1qh6nSsYY3cgZDt0lhzjkgO1kR0xvL6VYdq4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NXtKE1pLDZnxYL7Y248EUl2qWb6QgnCLbEaSd/oaclic48bS5ngFGsREe2fSCZYAa
	 1DRgkVLsNysBnrW03tit1EqUSygTOOgf37tIilgWQmj/Z3sgnBAdg0Bko/MnKb1LWq
	 I7oXweTIe1GBdMIIhkWeZcXqGW3NC0LPZTuUcT1PrY0AHbIvpZRka65sVpNfl9sERU
	 ke616rvgOPysWpOkWmjHZpUgFHxzXtJj3pGLYTKYTBqmh0yuogcy5XwilpLaAsbmIm
	 OPOompPFdeEpXADIsJRdPIU4d+xn5bQCq56vRS2pq7PBCqvknHXY6lnof43NMv8ASn
	 ZNYrRaxWCjDOw==
Date: Tue, 1 Dec 2026 06:12:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
	alexandre.belloni@bootlin.com, krzk+dt@kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	linux@roeck-us.net, wim@linux-watchdog.org, vikash.bansal@nxp.com, 
	priyanka.jain@nxp.com, lakshay.piplani@nxp.com
Subject: Re: [PATCH v7 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Message-ID: <20261201-beige-swift-of-effort-abb2b2@quoll>
References: <20261130052823.3758338-1-shivprakash.gupta@nxp.com>
 <20261130052823.3758338-2-shivprakash.gupta@nxp.com>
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
Content-Disposition: inline
In-Reply-To: <20261130052823.3758338-2-shivprakash.gupta@nxp.com>

On Mon, Nov 30, 2026 at 10:58:20AM +0530, Shiv Prakash Gupta wrote:
> Add a Devicetree binding for the NXP PCF8525 I2C RTC. Describe the
> optional INTA interrupt used for RTC alarm and timestamp events, and
> the INTB interrupt used by the watchdog.
> 
> Add a property to select the temperature-compensation crystal model.
> Also allow the common start-year and wakeup-source properties.
> 
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
> ---
>  .../devicetree/bindings/rtc/nxp,pcf8525.yaml  | 88 +++++++++++++++++++
>  1 file changed, 88 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> 
> diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> new file mode 100644
> index 000000000000..a2fe4c2d36a1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> @@ -0,0 +1,88 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/rtc/nxp,pcf8525.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: NXP PCF8525 Real Time Clock
> +
> +description:
> +  The PCF8525 is an I2C real-time clock with alarm, timestamp, watchdog,
> +  backup battery switch-over, and temperature compensation for an external
> +  32.768 kHz crystal.
> +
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

Entire allOf should be rather placed before
additionalProperties/unevaluatedProperties.

> +
> +maintainers:
> +  - Lakshay Piplani <lakshay.piplani@nxp.com>
> +  - Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - nxp,pcf8525
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      One interrupt may be INTA or INTB as identified by interrupt-names.
> +      When both outputs are connected, INTA is followed by INTB.
> +
> +  interrupt-names:
> +    oneOf:
> +      - items:
> +          - enum: [inta, intb]
> +      - items:
> +          - const: inta
> +          - const: intb

Entire interrupt-names can be simpler:
- items:
   - enum:
   - const:
  minItems: 1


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
> +  start-year: true
> +
> +  wakeup-source: true

Drop these two

> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false

unevaluatedProperties instead

> +
> +examples:

Best regards,
Krzysztof

