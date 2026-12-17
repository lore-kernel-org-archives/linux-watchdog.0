Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489812;
	b=pe11hm0HpmFPwrGyPlg+tPVWVjDO0bA+EbBtuDZKg/9pZag0xYWC12Zns2OliqBjfdnd
	 os266ZxX984RDW8WisKbemqkI6L9r9M8I4Rbv15+rJtpmW9JQdjY1eQbqISpTH1tqFjVd
	 113K5LVHfa6ifhiCG2Wkij5Qm3+7KDBElg14XbcoazV8cmH9idSZA4KA2372Zwd+d2CIi
	 KyB/92uxN/OB8cDsChfZLU+pDYa4eIY5S4f3jcPCe7ivdaTcqoOG4p7ejT1kzxWLE4SaJ
	 saX943jdN/pS/SX7U+z1GSSrD4bGg7m+4Em+eDVpVaPk04Cnpkuvj3uFq0XB95O63pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489812;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=zC8pc6++Qt05EzzPDJCTEKwOZmP5DyWaIuZ6Up8Hgx8=;
	b=zvVgoo2CacwHfgMm6ifNydWvdouc4kkDKt0LfgyqluafDDSM9erd8Oo/L0Ttdbq69YHv
	 CLqlZr9RZri3pEU7K/m2O/8r/u0aoDXbRaE8N5GeDYEzv2TBNg3OGUrY0Kv/n8n/Clf6p
	 YF8VIxDARIZpMxGu3mOPNz9ALoGXe+26REEUVMwnk9W9xthgn0HGjcZx/aBDHqhZ96AEC
	 50YI4we1rzV6G7ws+gfMhOXwwa6trDpP2x1MCQPrDTrmbCz8RZkwbLkcVTThrfCj/00g9
	 6RTm+gskiCBCwZE9LV00oCmH32mjWRB5Y0VWR0a4xpd/8O/0lstJvI/F+w1dNUv4pMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYhWDEil;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899C0606A31D;
	Thu, 17 Dec 2026 06:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYhWDEil
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9374E1F00936;
	Thu, 17 Dec 2026 06:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489812;
	bh=zC8pc6++Qt05EzzPDJCTEKwOZmP5DyWaIuZ6Up8Hgx8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nYhWDEilBmSfUQ0e27Lf4YPExK3+4NPD3WY4ReCCXbfOL0MLhShdf9sTAvyyI5Msc
	 frjDbnhWHNwKMVve+QyZUCvPj98CjCd2sPbFr7BZTSH4u7Jf6TsiPH6JxgXKWgxnZ+
	 Q/BQkMyBCFkyG2xTyR3xfFjPUzpfucu74ZvwirsqrkUtCXvQ26nftGvHrX3GwPb4V2
	 yFaoOJGke01NzUo/N68Bsnx0M09o+APtgSkzSEqvfBwPpqdR3YB6d9+AOcGzq0ms87
	 LnEv5Icsa/ak0YCgzdhLbEZ0K5bMChcEd+apujsYj2DfniAtjW2PWED9J7tF0OPZE3
	 6jUe/ge9WOmqA==
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add
 R-Car X5H support
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216163820.25441-5-wsa+renesas@sang-engineering.com>
References: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
 <20261216163820.25441-5-wsa+renesas@sang-engineering.com>
Date: Thu, 17 Dec 2026 07:43:29 +0100
Message-Id: <179748980924.16237.16974115651166335328.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 17:38 +0100, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family. This instance
> utilizes 2 resets, but only 1 interrupt and clock.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
> 
> Change since v1:
> * add else-branch to enforce old settings for Gen3/4
> 
>  .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 37 +++++++++++++++++++
>  1 file changed, 37 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
