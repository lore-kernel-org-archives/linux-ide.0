Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008282;
	b=LvKs0v72cgslHjrSTvNhQhCab5AXcojpxAIIdrixRmyc82Vll2JRu3lXdMi9AGjHcQpd
	 XDXlVxnCqBmqt9fDT2QsEDvg2z1L389Iw0CuXOdycxLn43iZXicl9QzkKbIqJRh0pQ+gR
	 /9K4B7wYMjzWe9b/6XYkQ0lgYsAXCFZJxhL5NivHJ6CR6WRlVU5LdHAUgOQBxbLxO0hDI
	 zk95gV8K9Bibm2+m09JFZ1WtNKs0iQoqzGi/r47s1d7nwsZKFPnoPCSo/gxLrhiliBSaa
	 oIJSTHuKhpTCuJm6BTDegf0GfnX9u0FK4d6loLFbyyZ/CFv4cGLKza5+99gUd8dVY/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008282;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=VTp023xzKbC15Fn99uUKIF2O0/zYue09HDQElV89S5k=;
	b=5TqqJsxwlhwjuAV4jib6iRvAS6ZF3LnxDERfQ6sYuSsZ0wHZoFS/G3ELXf8Is+zni0sm
	 LI1+3dxoSUIz/xxYHVhgqceYQQ2sfA0Ccgl89yrQGJXz0FEfeUEjOmSsKnNVVoju0GenM
	 +Zk8fJLoMhlbDtGBDm0va+t3bZZda/iKAmCoPggw4ES+lZ/Y592GTTfFyCqFnhNvARRXa
	 LW509Pe4bieyapLSlih90pUFLAlagWg2n9506bfttTE7gMdRs3iM0Bj4bTVVTsNpdpAUt
	 jtBfdShTmvjYSq6Vj1MpQHcU1Sf/Sud/tDrGlkXp6h+AIgIDjHyta/jyL3tf4KAAbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+4FfXRI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C38F606A329
	for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 16:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+4FfXRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2843F1F01563;
	Fri, 11 Dec 2026 16:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008282;
	bh=VTp023xzKbC15Fn99uUKIF2O0/zYue09HDQElV89S5k=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=H+4FfXRI2oeBnMdD/1HTTWoSL0A5AxDfnivnoMPRb957h/g0ZqW8yRpTfIlpqo/9/
	 kXL6TOzxtyBKKeM951IEy5V7Q5HFkDRqMLJYyP/csi+EdRyoevLrt6BlJ0Mp42Nq8q
	 yIJIKq8liu+2Euluy/ymd2Xsgl5bhBP7mRTLlXu10LwgXS0VIJsZiIXbYK9lj1wJk1
	 ArZjm2PQBatfzarTEMU/BPCJqBVAdSE/6pNbVnSxSU9VnNOQuqeM+wUZJKMwA5LOHc
	 JqQZaqDkUPYSGq8kWjuFpD59lM2H1gx1MAWlDNx7KwTxcLjqEXU8GqU5aeyUx9o0F9
	 0y2nHK6udJdQg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAB9391B056;
	Fri, 11 Dec 2026 16:58:02 +0000 (UTC)
Subject: Re: [GIT PULL] ata fix for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261211073329.577005-1-cassel@kernel.org>
References: <20261211073329.577005-1-cassel@kernel.org>
X-PR-Tracked-List-Id: <linux-ide.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261211073329.577005-1-cassel@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/libata/linux tags/ata-7.4-rc7
X-PR-Tracked-Commit-Id: 948b5510768d82e9578ffcc7ecd1817c42c665a4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 062d1f2c1539c983ab7422c9e8b9b9eeb41d5cb6
Message-Id: <179700828057.812748.16956586631904096550.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 16:58:00 +0000
To: Niklas Cassel <cassel@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-ide@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 08:33:29 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/libata/linux tags/ata-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/062d1f2c1539c983ab7422c9e8b9b9eeb41d5cb6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
