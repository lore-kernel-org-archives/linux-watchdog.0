Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521970;
	b=12M9Zak2o68W3PnrlvCBTJJ43nYzd5H96Ij3TpOt6OZMiEibDrY+7/vvllQGtB4D3evn
	 YYG9MZ09tiXRY5SSigy4XXH1eIk5w7M3pnFnIdZ2VyWXSX4p8VS3c0PFIWdr9feJu8U2e
	 LSzkSw2zh6AY5lMcdMfqmgZzJBCNc6xHmBiBT8wDNJpH00VeBJIa1gxeiOnE/LrChPCik
	 Tmpk4EFu1Mk2lWk/2HTk84tF1LzhMB/F1ZcQE/UR5hxlt38akx1mU5p1eCZzCzO/ONoF+
	 ssrKBFoTRU3TMTYB75TFZOSERdvgAJdd7B2qsXPieM7gIH87o+MRNWsAmVnL+trTiAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521970;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dfVgAXHUktXVxSHZ52YJBIU0cK85/KzOT7M0TWUOdSE=;
	b=Z0PHYei8TIh7587L/rlTe3LbOAoUnYS9En30U96KSaflgyip42c/JugV5I/jYmTlashY
	 qlJw03UgBi5uEB8bmdZPfPREVHmMpm6mCeLXFnXNEaY/RYfc6ip1A4XWOJugjlt2SvoWK
	 ykwWvVIjsSwQIzFi9QMkQipl5yEr/l12upD+OwWLYx5wWVbemG9dFT7TTbPNBKUJk8eYG
	 8gZmuNa33oB00FT9skyUH6yhx6oBQV3/uKAceGR0kV//+EzPFKZSwBBdbReHh4NUo5hLT
	 PHvqrqrC38KoS0VzEa7cWyIvqMxPUDZONB7BPkgjJjkfVtZjNW+PFmnY4ehi+OLrwlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIQpye6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF0C606A31D;
	Thu, 17 Dec 2026 15:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIQpye6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFA21F000DA;
	Thu, 17 Dec 2026 15:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521969;
	bh=dfVgAXHUktXVxSHZ52YJBIU0cK85/KzOT7M0TWUOdSE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dIQpye6V7XaVD3/x/kR6QM+Ml3LkkYWVXsz53a/w5rkygnc0NRTrvbxmGKrSMpbNT
	 PIAdj26hxDypnXRNM2hWZGntmoEpEIFbVLlidCvkiJdPBan7B+/I7ZVjRbn6m7lZjs
	 41BluIK4ZDzE3UliTdhc/c8pZmuM088PaielV3k+B35rfdj2o3UJBWEEqIqCo7nMsn
	 jxoggBCvdEwMNLZqoUfdw6hQlM82xK0o6Ml5/xl5ZTj+ldr7zZDG3jxC03D+Z2rhXx
	 JSpzRPLW6gdb9i2DBE6D1EI/iwjmpxUwh30SyiTyQRaucZy6fXc67O9kaxLPt6l5i7
	 FvwigbTnBQqWQ==
Date: Thu, 17 Dec 2026 09:39:28 -0600
From: Rob Herring <robh@kernel.org>
To: Anatoliy Oleinikov <admin@wizle.tech>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Robert Marko <robert.marko@sartura.hr>,
	Bartosz Golaszewski <brgl@bgdev.pl>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: watchdog: gpio: Describe enable GPIOs
Message-ID: <20261217153928.GA335147-robh@kernel.org>
References: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
 <20261215-gpio-wdt-enable-gpios-v4-1-864dc3536a14@wizle.tech>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-gpio-wdt-enable-gpios-v4-1-864dc3536a14@wizle.tech>

On Tue, Dec 15, 2026 at 04:34:19AM +0000, Anatoliy Oleinikov wrote:
> Some boards gate the reset output of a GPIO-fed watchdog with GPIOs: it
> resets the system only while those lines are asserted. The TPV706 on
> the TP-Link SG2218 switch needs two active-low lines.
> 
> Describe them as enable-gpios. They have to stay deasserted until the
> watchdog is fed, so a gpio-hog cannot drive them.
> 
> The common GPIO consumer schema allows a single enable GPIO; allow two
> for linux,wdt-gpio, as it allows more reset GPIOs for mmc-pwrseq-simple.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>  .../devicetree/bindings/gpio/gpio-consumer-common.yaml | 18 +++++++++++++++++-
>  .../devicetree/bindings/watchdog/linux,wdt-gpio.yaml   |  8 ++++++++
>  2 files changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml b/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
> index fa0148758b4b..3be0412ed230 100644
> --- a/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
> +++ b/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
> @@ -18,7 +18,6 @@ select: true
>  
>  properties:
>    enable-gpios:
> -    maxItems: 1
>      description:
>        GPIO connected to the enable control pin.
>  
> @@ -60,5 +59,22 @@ allOf:
>        properties:
>          reset-gpios:
>            maxItems: 1
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - linux,wdt-gpio
> +      required:
> +        - compatible
> +    then:
> +      properties:
> +        enable-gpios:
> +          minItems: 1
> +          maxItems: 2
> +    else:
> +      properties:
> +        enable-gpios:
> +          maxItems: 1
>  
>  additionalProperties: true
> diff --git a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> index ae85f1b39206..c56f2f32d2be 100644
> --- a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> @@ -18,6 +18,13 @@ properties:
>      description: gpio connection to WDT reset pin
>      maxItems: 1
>  
> +  enable-gpios:
> +    description:
> +      GPIOs that gate the reset output of the watchdog. It resets the system
> +      only while all of them are asserted.

Just rename this to something else. The semantics of this are different 
than any other enable-gpios user.

Rob
