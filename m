Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727028;
	b=0F4NqYAsuOv87wRtNQcSU9COkzw0/w0Fs6xWu1xC3ENSE7jxqIs8uCH8St7GIQ/6JUxC
	 xIEXLy34R6uDWKJYY8UQX9+4nUF4WB6EzLmG2NCKl90cQIdTiJO8EzeFcpUw1CXzaMmCM
	 0FuOLjHkEtiySrcAlgSjBQY7/dLY5tYbVFq2RtlOzFd7Nq39MW3D1cBtKeI3JRN33OzUZ
	 mg6sx63727/WaAJGhrXdHz2SAnO51wOsQGWSFzMZ0QOwyQfLtK9fuNEoxS0ARHuKAzn6Y
	 9BMwdh7TDHu6jsr2ZOodxEXrXLQqfAq6lwahe3atYUZrQlYEsmERHlgw7FfEFs8bisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727028;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=nx7Y89OJJe7ndrMhx4bst0bUN9ecNTWPPoYBqhsJgeI=;
	b=bUHk/qUx/804MVj1tF8OA0vpOdckRWZeIJSrYBzQOwY6PVl4F2T8s2ubJIbz5Dl2twBw
	 HKpVdCTkRHr8vqzkYgrTG4vhxyV/5Wo9dFspCECekskYrNUtHEvoDvCuBcFsOIreAwmpT
	 WNZoYNgOBQdcDLhSrRtnTPn6z5Rpi5hlsT2r0NbGaYpq3Z7pJ1UPAnKCrYQjMFN6nEj1I
	 JsgDZesuYA9t5sI5XC80e3uVBAbyMppSCuWGJYb5IuxzlPQ2Udx1k72mQ47AqBOIj8kvr
	 OwnKbdInwJt+9Acs//Txwh7SWZztod3szTo0hkTmOyj4zFegY1X+QHtVDdINTgBsKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J1RpGhRw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE02606A31D
	for <linux-rt-users@vger.kernel.org>; Tue,  8 Dec 2026 10:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J1RpGhRw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796727027;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nx7Y89OJJe7ndrMhx4bst0bUN9ecNTWPPoYBqhsJgeI=;
	b=J1RpGhRwJL2/CHFwmr/r1bw8wK8yKEr+oywohasLaobI24VQWCuYyd7NJMOktcnOw3lMX1
	7Du6OC8xfWy7XqioilkS/o10spHPnjwCYNvJbihL0f2ziJ+5J5DPWHlMWg+rFy8gkTKvNX
	74oRK9Kyw7/wpHV5Q0dcq1PwIw3SgXo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-216-bffjDTVfNs2xww9Pvcufzw-1; Tue,
 8 Dec 2026 10:50:24 +0000
X-MC-Unique: bffjDTVfNs2xww9Pvcufzw-1
X-Mimecast-MFC-AGG-ID: bffjDTVfNs2xww9Pvcufzw_1796727023
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5D9CE18557BA
	for <linux-rt-users@vger.kernel.org>; Tue,  8 Dec 2026 10:50:23 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5ECAE30003AA;
	Tue,  8 Dec 2026 10:50:22 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: John Kacur <jkacur@redhat.com>
Cc: Linux RT Users <linux-rt-users@vger.kernel.org>,
	Tomas Glozar <tglozar@redhat.com>
Subject: [PATCH] rteval: Add missing copyright entries for E2E tests
Date: Tue,  8 Dec 2026 11:50:04 +0100
Message-ID: <20261208105004.780435-1-tglozar@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

E2E tests have SPDX license entries, but without a copyright
attribution.

Add the copyright attribution according to the year of creation.

Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 tests/e2e/basic.t       | 1 +
 tests/e2e/engine.sh     | 1 +
 tests/e2e/loads.t       | 1 +
 tests/e2e/measurement.t | 1 +
 4 files changed, 4 insertions(+)

diff --git a/tests/e2e/basic.t b/tests/e2e/basic.t
index a26f211..4c0d362 100644
--- a/tests/e2e/basic.t
+++ b/tests/e2e/basic.t
@@ -1,5 +1,6 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
+# Copyright 2025 Tomas Glozar <tglozar@redhat.com>
 source tests/e2e/engine.sh
 test_begin
 
diff --git a/tests/e2e/engine.sh b/tests/e2e/engine.sh
index 9e33be0..bd120e7 100644
--- a/tests/e2e/engine.sh
+++ b/tests/e2e/engine.sh
@@ -1,5 +1,6 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
+# Copyright 2025 Tomas Glozar <tglozar@redhat.com>
 load_default_config() {
 	rteval_config=$(<$RTEVAL_PKG/rteval.conf)
 }
diff --git a/tests/e2e/loads.t b/tests/e2e/loads.t
index b49002c..2b41200 100644
--- a/tests/e2e/loads.t
+++ b/tests/e2e/loads.t
@@ -1,5 +1,6 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
+# Copyright 2025 Tomas Glozar <tglozar@redhat.com>
 source tests/e2e/engine.sh
 test_begin
 
diff --git a/tests/e2e/measurement.t b/tests/e2e/measurement.t
index 62c39eb..a83c415 100644
--- a/tests/e2e/measurement.t
+++ b/tests/e2e/measurement.t
@@ -1,5 +1,6 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
+# Copyright 2025 Tomas Glozar <tglozar@redhat.com>
 source tests/e2e/engine.sh
 test_begin
 
-- 
2.56.1

