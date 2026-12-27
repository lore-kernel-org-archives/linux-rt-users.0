Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403182;
	b=XsuuwWVy5VBtF6LzRY/fjPPh5mBLx73CFRsLDWr52jDyZxe/IqhhC0A1STF5s6Meu646
	 FTSHNzszWo5QSMV3iYljmnBb5As9eu/vyl/Ct7TgFUIzliNZVE+lls/ejt7jOBJbM8XSL
	 HWdlkxAEJXnG1ALdCf+FY8aZmRq2PuwEQXQGMQDr22IxrZsbmBhcgqJiep0q2ZpezgNWM
	 vDVTZMQslpCHDjfZkoMmWIryQfzkloDCpPjZl/2hzDY6Eg/bI/HJWRFu1ZCyntoO8R6eT
	 johy/IvuRDGb+Avom0kCJVXe1P2kqdpQI6FqpssxNFhPlL/pVENoXIJwkFpa0Kb+78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403182;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=sEEOq6YsmVuUaOnOZ3sGPCVoATmw1LQbiiDAGcuSTMY=;
	b=cv0xx5XICoSPjLoqYkRKRm/6Lwj0+mX1C9eRPh8Cxcr0OQ4Li2aSFtlmhfWPsfuQPbun
	 Yqou0EDEHfzqPeAyXHrlGFUVzb3ZZpUKOVJtLtSdHWT3Z/scY694m6yp1hWij+YNCW/sV
	 hyNAX7sCkwTU19HGZ1llp5wpH166n9N3JjLHv6/9v1YglAKUwlbcnIZ6cZkpo5Yb1qqQ/
	 j5Mgh7+8uR/mfj/IEl010GZwFdayMInJMNTS5QBSw2QC6kOeekl+BX9Y/EVYfGhRQvZr4
	 EctDeeRQz7scDVstl0sQGPjXibCcVvcGUHBcrYkJMc64NnPLiaacuzoZMo4mhu/HrbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDF9606A32C;
	Sun, 27 Dec 2026 20:26:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4211F000D9;
	Sun, 27 Dec 2026 20:26:22 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.6.166-rt88
Date: Sun, 27 Dec 2026 20:25:26 -0000
Message-ID: <179840312669.1641582.17953067300005416180@demetrius>
To: LKML <linux-kernel@vger.kernel.org>,linux-rt-users <linux-rt-users@vger.kernel.org>,Steven Rostedt <rostedt@goodmis.org>,Thomas Gleixner <tglx@linutronix.de>,Carsten Emde <C.Emde@osadl.org>,John Kacur <jkacur@redhat.com>,Sebastian Andrzej Siewior <bigeasy@linutronix.de>,Daniel Wagner <daniel.wagner@suse.com>,Tom Zanussi <tom.zanussi@linux.intel.com>,Clark Williams <williams@redhat.com>,Pavel Machek <pavel@denx.de>,Joseph Salisbury <joseph.salisbury@oracle.com>,Luis Claudio R. Goncalves <lgoncalv@redhat.com>,Stable RT List <stable-rt@vger.kernel.org>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list

Hello RT-list!

I'm pleased to announce the 6.6.166-rt88 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.6-rt
  Head SHA1: 82c24bbbce45b3966705bd2aea603ce54f9b0350

Or to build 6.6.166-rt88 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.6.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.6.166.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.6/patch-6.6.166-rt88.patch.xz


Enjoy!
Clark
