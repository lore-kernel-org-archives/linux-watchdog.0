Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438794;
	b=ka6/Vs+adDcwdYp6XvfKc0KLPniskN9LhK/V6JLzUcqyGesadF5dByCymDr++8HeCDH4
	 s4jifTkM4R3px22mRQIcjoO2kQS0PRtS7H4xhlJ70xEH/PnCzLKWB18jPGuUyYSGRRd40
	 Aorn8kK/TRXgfBLEzhK28Rn/VCgpq/lfxhXHn+jDtZtOWRZTHqugXeBTbpVVLkROK/3yw
	 l7zy4G+QIfAl+4YdBRbyGulExa9mBAzp+7tWiXJB7x0N6v3pgU2YKcD7vbqA4rYPjhexM
	 qqrA4TaJNj2um92xTCJgHSQpS6Zh99satNN1qCiHnsT6IeMjVqXaifwv+F8OXacitUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438794;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EVySQrhkhXS+XbeSlNYiNI4smM/BsqnDjf9EfDCLUX4=;
	b=3DWeVgoMq36uTZMEdLy1CwimeCO+TAUlPqgO9WICRpS3r4EugPIgSTJHlJhZsl3DGizR
	 wWsPDJViukvnP26lC6GeHQ9R17aPDHfkLwcYh+hTZvT/wnIgBLIarojE4X0EvdD1wsopW
	 4JqqvkFZw37sdyDcqZS+Ie8Qgl6IN/c8KKUH4o4E0//zrkglyqFz89Oa2XS7LxT0QRsS6
	 z+xT9z7xFt3h3ia434I3cjWyUxCkPEISEHEBfrmwkqCzcAcdwVOecjDFohNjtDpAHlK/R
	 VDbUnZXuK2qX+euADHdyeMi/xwX/K3yW7kijMxJihyBpk+z/q1yWwM7q6G+VU1QKVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tlff3wya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65783606A682;
	Mon, 28 Dec 2026 06:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tlff3wya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74C11F000DA;
	Mon, 28 Dec 2026 06:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438794;
	bh=EVySQrhkhXS+XbeSlNYiNI4smM/BsqnDjf9EfDCLUX4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tlff3wyaavLxWc6xS2Sre8gvUCj2gOzI1SDJPDJSi3MgyIgF1oKTl5t30pZz2U1sh
	 5hGFJaASabZFSF3o3eGn3SOCM6kAnQEZE1IVxhxnagzq5lzExBvSHfHCp9sTv7pHgn
	 j5fECF9ANyT6jF5bqe8JKdc9G7AWQPWfb3Y/5uSxCwJCCCmX/UTZ1yD6yJHL4o00iK
	 s/ZECUhvqNMMx/K3E2edseNIEJjlIQnQlYVTCnKGXWjvfQSRFZL9XMMSAn+bWYhjcY
	 T4cMDKPZ6x1hM/B286JI9gZZ+6BLIqxMXhemUgad0DJ30xHMZQLEpcVXbQ0mSN5Ue0
	 txS54EUSDzr0w==
Date: Mon, 28 Dec 2026 07:19:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Anatoliy Oleinikov <admin@wizle.tech>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Robert Marko <robert.marko@sartura.hr>, Rob Herring <robh@kernel.org>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: Re: [PATCH v5 1/2] dt-bindings: watchdog: gpio: Describe
 reset-enable GPIOs
Message-ID: <20261228-dashing-flashy-jackdaw-cbb670@quoll>
References: <20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech>
 <20261227-gpio-wdt-enable-gpios-v5-1-d9a0f9182e78@wizle.tech>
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
In-Reply-To: <20261227-gpio-wdt-enable-gpios-v5-1-d9a0f9182e78@wizle.tech>


On Sun, 27 Dec 2026 11:03:16 +0000, Anatoliy Oleinikov wrote:
> Some boards gate the reset output of a GPIO-fed watchdog with GPIOs: it
> resets the system only while those lines are asserted. The TPV706 on
> the TP-Link SG2218 switch needs two active-low lines.
> 
> Describe them as reset-enable-gpios. They have to stay deasserted until
> the watchdog is fed, so a gpio-hog cannot drive them.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>  Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




