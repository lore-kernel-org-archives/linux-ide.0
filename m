Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327453;
	b=V1IUB6zNIWiWpJmCgDJyQsnM9wBTZjay5xiWl5ZcrjUzTlDUkQSWDyGuxXRj8j1vSk1e
	 ZkLGyNXi4hhGMPd0SKYL7Ubm3pQ3CAHWERnxctOBQ0M+EnhJt6XPjtALWBRikkLfufMmQ
	 RZ+WeFYa2wYQL+AlPS+AATHF9aM4/CshM4RmDLDMgJtLWn7aFY09aFy3Bc151rlRCCeh7
	 P5e4ViFX0bKC4m8ONLCAOFPWD4mERPzDeSGQHGXGaIaBPKR0Xwopvvc91RTaCEJROzME9
	 vnxOxLdglcmrVlcuYlmSGwjHawDYH8XtK4cVEd/iB/AI6nUYAabR/fzHfCm+3GjUupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gAgCGeeGg6v81w13SdZL/ZKU+aVbVqd4uH85d46HQz4=;
	b=kEQoYcQNn4UzV8kRgw6Jn6BZzhZc2rIjh9d7zKKgFBK4ON7j/etURWk1+0IXeUTtj9DP
	 NAfrkAmerYfMnT7wxF7+PLNSQRovAzwjNlGedNKOxHdMK+JChghXWDRDqy4s7oUFDMjo7
	 GV3y1vYtvrWf4w721fWt55wVqC9FoXhJa1jniKDcbsg0uY1fzpsIw2jCSjQAg9iyB2pYW
	 it9jrffCjHkborsfX7V0Rag+jpCcK+BXFQh9S3EaWT15qOs5XWiR5m3M8QpZYyNzEPaEF
	 +6ZsS+v0Pcix8yxegxOU50ZwgBjAr4FKjoOSrvbVhmmSheSN8hiLrHePQjg31O6IkTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvswxORo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D76B606A31D;
	Tue, 15 Dec 2026 09:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvswxORo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90791F00936;
	Tue, 15 Dec 2026 09:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327452;
	bh=gAgCGeeGg6v81w13SdZL/ZKU+aVbVqd4uH85d46HQz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DvswxORoi7hmAvqDUbDKy1RJMheRWaTdqR/CKatBE0DUBIZzAkBsTAElhASMRp/ix
	 ReeNT3jmRMY+WhMyYyHactQC71t/BIbeboLMCASFn7Mzh3XbZ5OpE870I7+40u2bJO
	 ESHRxmAq7Aeo9Y3L1QWarSV6QUS9t9RJC+y5+FFwzBX7b910ZzD6OV9CKEYFcL+QxW
	 DwEqqhta/TCZcTiNr7kG9QflwZ3EPAzxI9oofHim/JUE/PMbQq0CDEqlwFYJN2NcV+
	 AT+XG/MyAgzr50VQfwlhlNXK1IxSQ6K92OymWKgjf6g71csC8fHGrzIDu+kqubfe7Z
	 t8U9fF79M0sPA==
Date: Tue, 15 Dec 2026 09:37:26 +0000
From: Lee Jones <lee@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Grant R. Guenther" <grant@torque.net>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alexandre Torgue <alexandre.torgue@st.com>, ATI Inc <hyu@ati.com>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Hannes Reinecke <hare@kernel.org>, Jeff Garzik <jgarzik@pobox.com>,
	Jens Axboe <axboe@kernel.dk>, linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org, Mans Rullgard <mans@mansr.com>,
	Mark Miesfeld <mmiesfeld@amcc.com>,
	Niklas Cassel <cassel@kernel.org>, Ondrej Zary <linux@zary.sk>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Stefan Roese <sr@denx.de>, Tejun Heo <tj@kernel.org>,
	Viresh Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 0/9] ata: Fix probe unwind, DMA, and lifecycle issues
Message-ID: <20261215093726.GT4353@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
 <dc29e41f-48c1-4f07-ad96-0fbe57555644@kernel.org>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc29e41f-48c1-4f07-ad96-0fbe57555644@kernel.org>

On Tue, 15 Dec 2026, Damien Le Moal wrote:

> On 12/11/26 20:40, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series fixes nine probe-unwind, DMA-mapping, error-handling, and
> > lifecycle bugs across libata and ATA controller drivers.
> 
> I applied 1 to 4, 6, 7 and 9 to for-7.5.

Thank you Damien.

> Patches 5 and 8 had comments from Sashiko that I think are valid and need to be
> addressed. Thanks!

I'll look into those right away.

-- 
Lee Jones
