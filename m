Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532641;
	b=TzaHQXnhKcb+W4AUC+bF5+IVPNLi4wkxIMNb4+kI0n9u8NGW7h3sz7lixjgvRFQ/dxaf
	 9Mca9zyW4WluogmAJzs0ut1l9vHbY/mpCnee7pU7EBfULPibp1EAgrUb3iEKvoeVKsgAn
	 10aPZz9TmmQKA3/Ucaoh+bOSDWp1u1v+kyeCJYjghfjuboRV2rW92R9Dmom5bSixUA+uL
	 6IQlGK9YPYaJvRmxVKhlCx4BsQJ6MPf7llQ9LK1ftemAvAk988RVFwzM+3rfZ0IYlwvNx
	 Bm3RsYfOoTzfaH8SwAGgGAcUrF1LYQJ6YYcI9HpxSh8nP27yp0Cddzr5kAwD1ADzSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532641;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yOBtSotXegdKzypAaPqagn+/dicNyt3Qv3P2u0j2RNk=;
	b=03uPmVF0fjHiWKCsAlXqYjS2X3mRo6ZWMyKpbFD/LtD7hIWsM3IKjUNQ5nLSun2olmeB
	 MPGYTlTWbT2Oai/IEchsMY1ySm598GrzckXw33qLrm4ou2y2YU+KBHPdN2Np7YgJfPp7M
	 CrHEo7wJn6RU5UXTBc4ZGIm3Rm2PgSB7OQLx4x4fzmlQqY3G3onz6i8hROQkV0F2pNKUv
	 zJv6g4LgQqUeopU6yrs63Ip0nDdX3VGXbdbrIae4ykbXam/Cqriya+JSTtWpMBY98ss86
	 u9ksUkOEMkNBLkCsvYLBvV+xFry0uAEm5xZJMZFquYCa2s63nZOG9nuqFEDSbIlQV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwtLVDj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912FA606A31F;
	Tue, 29 Dec 2026 08:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwtLVDj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166251F000D9;
	Tue, 29 Dec 2026 08:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532641;
	bh=yOBtSotXegdKzypAaPqagn+/dicNyt3Qv3P2u0j2RNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kwtLVDj4J7WrZz5M9Ert64k01gtQLEx/vSTYTp2lgf4d2qz4M228OwsNJ9y+e7SbC
	 qud/VMDVe+uvM1i4PGfi+EU1cCZOE8DMyk9/AGwr7Ot84p3Rpp0IEnR6XNhim0V3g+
	 bWRrScf9Sklsxg7hepcq0QYVclsDJErHJUu6seSkb+ydfWerJ83E6tPSaJ7xWF5QK7
	 D8wTcdAuY4A0VVLSKUUOCOYSarPD4rhz//EsR++vGis7TYLZe1+PsN4abf9/mEhv/J
	 Iu0XrK6Z0KSMZWqpufXYyPgnQbMFxoH67pECtQJVYnirJo8FD9F/a0pHfGFONjB04Q
	 +iJB7mleEPsmw==
Date: Tue, 29 Dec 2026 09:23:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kanak Shilledar <kanak.shilledar@axis.com>
Cc: devicetree@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
	Jesper Nilsson <jesper.nilsson@axis.com>, Lars Persson <lars.persson@axis.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	linux-arm-kernel@lists.infradead.org, Guenter Roeck <linux@roeck-us.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-samsung-soc@vger.kernel.org, linux-arm-kernel@axis.com, 
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: watchdog: samsung-wdt: Add
 compatible for ARTPEC-8
Message-ID: <20261229-godlike-charcoal-husky-f1d6cd@quoll>
References: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
 <20261228-artpec8-wdt-update-v2-1-d3f7a5e7e43f@axis.com>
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
In-Reply-To: <20261228-artpec8-wdt-update-v2-1-d3f7a5e7e43f@axis.com>


On Mon, 28 Dec 2026 11:35:55 +0100, Kanak Shilledar wrote:
> Axis ARTPEC-8 uses the samsung watchdog. Document the specific
> `axis,artpec8-wdt` compatible in samsung-wdt binding.
> 
> Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
> ---
>  Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




