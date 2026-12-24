Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109691;
	b=IK1IllDEL0esaU1jRa+c23JqTpsEVkCTmJUXv4DXxuYi+ykyiBTMmpNJgKVPgFYXUJ6p
	 UuU7IFQHxSem07SmcE5MXHg2l98JrlGNDBbfiH/MCTBG4dfxwwU3EAMDKQDGabbFJ7zgB
	 mAZUJ+gzUY6QO5bZohYnCLUsA5UjxO7B89P7rOtLT/7ia0YAfc887WRJf04Iln7ykqzu/
	 6GnnWKDUkBKXXGMjPP3EzB8OLUOjuBary/gse9RcreLki8zrjGETFeR4iZFf9KA1Yxw/1
	 LKbKkmqwUvPtYrETCveSuGfBJzBcK+fQ9NSaQtpl/IaVteUZ6IwGgUCeNk7FuCg5cBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109691;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MYqWWfMvW3I4G67bphLh2LxOuHIVvmNg5WnLCjOS0FE=;
	b=r/PzZaYB4tWO+vLs5ir1PK3FlJK5nU9foRZJJvUCmcLcFJ7TwyhnRUC/oDyphZPLons6
	 i2MIAFj0DUtu5s6ax53eGhWwYTzGGeNSlOjLeKZj+h3aqTW8Qen/ke2YcwkUS0verAJ5v
	 8ZhNeUxV64Ad4P7OM0XUgEdqo3+pQM4DYLmk32HtCUcB5hV+CUMTScWT/HL7CTT3i0tpi
	 J42fjyHZHcXBU3YGAyg+KiwWbXTJmV1oFRpdsos1t48k52tDwvfs2eC+oeJjPeV0BXk/3
	 zpHlZn3pQSPNfjs6QL5Ja5B0ost219NTm7DrW+RAHsbJ/DIs4UEuKFIaQiEeSIsnMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQdQZCgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B432B606A33F;
	Thu, 24 Dec 2026 10:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQdQZCgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0D61F000DB;
	Thu, 24 Dec 2026 10:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109691;
	bh=MYqWWfMvW3I4G67bphLh2LxOuHIVvmNg5WnLCjOS0FE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KQdQZCggbgCHqLj9P/qOhIlulLtXK4xBt7YOUtMNm5IMgEA34cvOk9WO+PJc5Aklz
	 3/00Ef2h/8Y16taVgc4YJLL3e6RVLbEyZ9Oj8ZVzT/yMYgIbkRJTuu0SdvQ5sNKMMw
	 4inJzCwfGmZ1GBMOIf0YchO6nvj9Cmi2pGgRINpAl22pWG1oIxB9cIOFnvQXlplZlK
	 7jZM4o4kaVPmrZjsrVfayIXlafyuLgVV6VDRND+iIDANfEY0EGTGtTNg+GzaTKXa3Z
	 P4sXn8V1M/OBIu0NkHfFl6nl5F24DT7yoj0CkkFXfSuVoIxW8iNm/pY6H+7+GRCJOF
	 nW9uPeLT6Jwwg==
Date: Thu, 24 Dec 2026 11:54:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ryder Lee <ryder.lee@mediatek.com>, 
	Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH 2/2] arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback
 and add reset-cells
Message-ID: <20261224-gentle-gaur-of-science-e3fac1@quoll>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
 <20261223095529.953352-3-akkun11.open@gmail.com>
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
In-Reply-To: <20261223095529.953352-3-akkun11.open@gmail.com>

On Wed, Dec 23, 2026 at 06:55:29PM +0900, Akari Tsuyukusa wrote:
> MT7629's TOPRGU reset configuration does not match that of MT6589.

Does not seem to be true according to
f200385545586f8a5979af3ea73d6900af7943f4 commit.

Best regards,
Krzysztof

