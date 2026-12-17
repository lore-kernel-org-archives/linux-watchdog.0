Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537013;
	b=GLH1oS4ELmItRkI2uwthIJD9DsR2COdu8e8X30UZqsrI8mRfaplAY+4rBzqEI5XklXj+
	 tNxQoKfX9ZBYDOX5kiPTui8WROhkBy/e+KEso6Yyj29zFlsvR60eHNbTI2vaTER371dLi
	 /Xvhb32WagnqL6zLa8hpujAXv42zpL4uyyO31EscfpjzIKpcYuyULqyStI7L9c18EEU8j
	 VxDlkHlHpEJdjT/sTfLBuD729FWBMbM3pPvTLlWMSZ4BI2lv6yphFjQ5Jdv+XWVFN5uHy
	 vCin+BBZL0YmMXcj2zNyft3tWwhlIopSghJUNokPKxTsV9730pvCoZW1LkV5kAlUd+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537013;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=eFMuj02E+vdyFo9cq4LBLNjF9vPIIGUrnxZpLtoD6iQ=;
	b=ycuM8q88MdGPfwf1ziTyic3Zh2xIwaH/NSKBzXEPZ/bSmVKFJTi2apwu/YKiQ893ZNOE
	 AWAuDaGXcD73OLJOqt/dyu89FIzE5ThM97eH9fJ2NyRy3/8sq6TyyHBw3h+vpvnXrJ/gu
	 O1gmPIApRdNeZWyIskVa0h4rYX8DneEefoOpvEgoQtNGePZaUGYhzgm3yzFuV8TTTS+XZ
	 yQVIIOTuRq9tVoXP1+PjvArZlMvdW46hbIGnHfGBKGT8l+FbCEKvDLRcNSXFGNjpjTWlq
	 V6r+8AoA0OqUf2thUqj2n0YpqDpYV8Ju+jyu2aMJKCDJEM0tt/nqRpMd8+Hmxv2NPoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHdUIXi4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232E8606A323;
	Thu, 17 Dec 2026 19:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHdUIXi4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E9E1F000DB;
	Thu, 17 Dec 2026 19:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537013;
	bh=eFMuj02E+vdyFo9cq4LBLNjF9vPIIGUrnxZpLtoD6iQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=aHdUIXi4OCNlJinFtL3MPwKflaVko1mj//YjG8Ahj7p4361+ojtqFcpypPUYqh0jB
	 YYVrz72w5Wey4+wyROj/0N0jjIlO3s0UNI0eq5j/BTgp84IJUq47QL14xIbEFLo45b
	 Ny90y0ZAkbaoYPkEw7i9/tSHg0ZV+Ao56XNNwOaCUGPSI1EFzo5EFJuUEX2P0agXuz
	 tFnr7nJKxsnfjvugi3wW4Bt3HgvGO0KL9vn7qYQzT2gSUn96qxBE6jninwhxXGZ0Bq
	 Dl6qV2Lvo8j1SzYA30sT0uS1ErazBGshjUzD6pqJVmvSbD5EwLHXGUrYC5gXrTcvcs
	 gZN9os+fYJBuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E43380823D;
	Thu, 17 Dec 2026 19:50:12 +0000 (UTC)
Subject: Re: [GIT PULL] watchdog updates for v7.4-final
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261217155424.2474917-1-linux@roeck-us.net>
References: <20261217155424.2474917-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-watchdog.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261217155424.2474917-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-final
X-PR-Tracked-Commit-Id: 7707bec0811b883e0147b2aba628c69b492e3a59
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 5e10ddb56513264cfd29cd43575b56063079d8e0
Message-Id: <179753701145.669018.4156822590307915198.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 19:50:11 +0000
To: Guenter Roeck <linux@roeck-us.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 17 Dec 2026 07:54:24 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-final

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/5e10ddb56513264cfd29cd43575b56063079d8e0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
